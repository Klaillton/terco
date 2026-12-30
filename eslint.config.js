import eslint from "@eslint/js";
import eslintConfigPrettier from "eslint-config-prettier";
import tseslint from "typescript-eslint";

const foraDoDominio = "O domínio não conhece DOM, armazenamento nem relógio (ADR-0001).";

export default tseslint.config(
  {
    ignores: ["node_modules/**", "coverage/**", "dist/**", "dev-dist/**"],
  },
  eslint.configs.recommended,
  ...tseslint.configs.recommended,
  eslintConfigPrettier,
  {
    files: ["**/*.mjs"],
    languageOptions: {
      globals: {
        console: "readonly",
        process: "readonly",
        URL: "readonly",
        Buffer: "readonly",
        structuredClone: "readonly",
      },
    },
  },
  {
    files: ["**/*.ts"],
    rules: {
      "@typescript-eslint/no-unused-vars": [
        "error",
        { argsIgnorePattern: "^_", varsIgnorePattern: "^_" },
      ],
      "@typescript-eslint/consistent-type-imports": "error",
      "no-console": ["warn", { allow: ["warn", "error", "info"] }],
    },
  },
  {
    files: ["src/dominio/**/*.ts"],
    rules: {
      complexity: ["error", { max: 10 }],
      "no-restricted-imports": [
        "error",
        {
          patterns: [
            {
              group: [
                "**/ui",
                "**/ui/**",
                "**/armazenamento",
                "**/armazenamento/**",
                "**/homilia",
                "**/homilia/**",
                "**/main",
              ],
              message: foraDoDominio,
            },
          ],
        },
      ],
      "no-restricted-globals": [
        "error",
        ...["window", "document", "localStorage", "sessionStorage", "navigator", "fetch"].map(
          (name) => ({ name, message: foraDoDominio }),
        ),
      ],
      "no-restricted-syntax": [
        "error",
        {
          selector: "NewExpression[callee.name='Date'][arguments.length=0]",
          message: foraDoDominio,
        },
        {
          selector: "CallExpression[callee.object.name='Date'][callee.property.name='now']",
          message: foraDoDominio,
        },
      ],
    },
  },
);
