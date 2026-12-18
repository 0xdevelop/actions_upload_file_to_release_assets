<h1 align="center">
  actions_upload_file_to_release_assets
</h1>
<p align="center">
  GitHub Action：创建 Release，并把匹配到的文件上传为 release assets。Linux、Windows、macOS runner 均可。
</p>

从 [george012/upload_github_release_assets_action](https://github.com/george012/upload_github_release_assets_action) 接手，由 0xdevelop 继续维护。

源码 TypeScript，依赖与打包用 Bun，registry 默认 `https://registry.npmjs.org`。Action 运行时是 GitHub Actions 自带的 Node.js 24（`runs.using: node24`）。

```bash
bun install && bun run build
```

## 用法

`path` 必填，文件、目录或 glob 都行。其余输入可选。

`@latest` 是本仓库的浮动 git tag，每次发版都会指到最新提交。这不是 npm 版本，也不需要 Node 或 Bun。引用方仓库不用装任何包。

```yaml
- name: Upload release assets
  uses: 0xdevelop/actions_upload_file_to_release_assets@latest
  with:
    path: ./build/release/*
```

## 输入

| 输入 | 必填 | 说明 |
| --- | --- | --- |
| `path` | 是 | 要上传的文件、目录或 glob |
| `filename` | 否 | 产物名，默认 `artifact` |
| `tag_name` | 否 | tag。默认取 `GITHUB_REF`，必须是 tag |
| `name` | 否 | release 标题，默认 tag 名 |
| `body` | 否 | release 说明 |
| `body_path` | 否 | 从文件读 release 说明，优先于 `body` |
| `draft` | 否 | 建草稿，默认 false |
| `prerelease` | 否 | 标为预发布，默认 false |
| `fail_on_unmatched_files` | 否 | `path` 一个文件都没匹配到就失败，默认 false |
| `repository` | 否 | `<owner>/<repo>`，默认当前仓库 |
| `token` | 否 | 默认 `github.token` |
| `target_commitish` | 否 | tag 指向的分支或 commit SHA |
| `discussion_category_name` | 否 | 关联已存在的 discussion 分类 |
| `generate_release_notes` | 否 | 自动生成 release notes |
| `append_body` | 否 | 追加到已有说明，不覆盖。默认 false |

## 输出

`url` release 页面，`id` release id，`upload_url` 上传地址，`assets` 已上传文件的 JSON 数组。
