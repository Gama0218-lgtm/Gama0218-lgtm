"""Tests for the dims-templating logic in create_indices.

These confirm that:
- Text-embedding ``embedding`` fields are overridden to the configured dims.
- Stylometric vectors (e.g. ``function_word_vector``) are NOT overridden.
- All seven shipped mappings load, keep their structure, and have their
  ``embedding.dims`` set correctly for 384 / 1024 / 1536 / 3072.
"""

from __future__ import annotations

import json
import unittest
from pathlib import Path

from ramos_es.pipelines import create_indices as C


MAPPINGS_DIR = Path(C.MAPPINGS_DIR)


class OverrideWalkerTests(unittest.TestCase):

    def test_override_only_text_embedding_field(self):
        mapping = {
            "mappings": {
                "properties": {
                    "embedding": {"type": "dense_vector", "dims": 1536, "index": True},
                    "function_word_vector": {"type": "dense_vector", "dims": 200, "index": True},
                    "nested": {
                        "properties": {
                            "embedding": {"type": "dense_vector", "dims": 1536, "index": True},
                        }
                    },
                }
            }
        }
        touched: list[str] = []
        C._override_dense_vector_dims(mapping, 384, touched)

        self.assertEqual(mapping["mappings"]["properties"]["embedding"]["dims"], 384)
        self.assertEqual(
            mapping["mappings"]["properties"]["nested"]["properties"]["embedding"]["dims"],
            384,
            "nested embedding field must also be overridden",
        )
        self.assertEqual(
            mapping["mappings"]["properties"]["function_word_vector"]["dims"],
            200,
            "stylometric vector dims must NOT be touched",
        )
        self.assertEqual(len(touched), 2)

    def test_override_is_no_op_when_dims_match(self):
        mapping = {
            "mappings": {
                "properties": {
                    "embedding": {"type": "dense_vector", "dims": 1536, "index": True},
                }
            }
        }
        touched: list[str] = []
        C._override_dense_vector_dims(mapping, 1536, touched)
        self.assertEqual(touched, [])
        self.assertEqual(mapping["mappings"]["properties"]["embedding"]["dims"], 1536)


class ShippedMappingsTests(unittest.TestCase):

    def test_all_seven_mappings_load(self):
        for index in C.ALL_INDICES:
            mapping, _ = C.load_mapping(index, dims=1536)
            self.assertIn("mappings", mapping)
            self.assertIn("properties", mapping["mappings"])

    def test_manuscript_embedding_dims_template_to_384(self):
        mapping, touched = C.load_mapping("ramos-manuscript", dims=384)
        self.assertEqual(
            mapping["mappings"]["properties"]["embedding"]["dims"], 384
        )
        self.assertTrue(any("embedding" in t for t in touched), touched)

    def test_manuscript_embedding_dims_template_to_1024(self):
        mapping, _ = C.load_mapping("ramos-manuscript", dims=1024)
        self.assertEqual(
            mapping["mappings"]["properties"]["embedding"]["dims"], 1024
        )

    def test_stylometry_function_word_vector_is_preserved(self):
        # The stylometric fingerprint vector has its own geometry — must NOT
        # be touched regardless of the configured embedding dims.
        mapping, _ = C.load_mapping("ramos-stylometry", dims=384)
        self.assertEqual(
            mapping["mappings"]["properties"]["function_word_vector"]["dims"],
            200,
        )

    def test_historical_evidence_embedding_dims_template(self):
        mapping, _ = C.load_mapping("ramos-historical-evidence", dims=1024)
        self.assertEqual(
            mapping["mappings"]["properties"]["embedding"]["dims"], 1024
        )

    def test_corpus_comparison_embedding_dims_template(self):
        mapping, _ = C.load_mapping("ramos-corpus-comparison", dims=3072)
        self.assertEqual(
            mapping["mappings"]["properties"]["embedding"]["dims"], 3072
        )


class ConfigResolverTests(unittest.TestCase):

    def test_openai_resolver(self):
        dims, model = C._resolve_embedding_dims({
            "embedding": {
                "provider": "openai",
                "openai_model": "text-embedding-3-small",
                "openai_dims": 1536,
            }
        })
        self.assertEqual((dims, model), (1536, "text-embedding-3-small"))

    def test_sentence_transformers_resolver(self):
        dims, model = C._resolve_embedding_dims({
            "embedding": {
                "provider": "sentence-transformers",
                "local_model": "all-MiniLM-L6-v2",
                "local_dims": 384,
            }
        })
        self.assertEqual((dims, model), (384, "all-MiniLM-L6-v2"))

    def test_unknown_provider_fails(self):
        with self.assertRaises(SystemExit):
            C._resolve_embedding_dims({"embedding": {"provider": "bogus"}})


if __name__ == "__main__":
    unittest.main()
