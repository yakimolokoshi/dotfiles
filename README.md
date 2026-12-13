# dotfiles

個人用の bash と tmux の設定。Vim は [myvimrc](https://github.com/yakimolokoshi/myvimrc) にある。

## 別の環境で使う

必要なもの: `bash`, `git`, `tmux`（3.0a 以降）

```sh
git clone https://github.com/yakimolokoshi/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

- 既存の `~/.bashrc` と `~/.tmux.conf` は `<元の名前>.<日時>.bak` に退避する
- クローンした場所は、導入後に動かさない（動かしたら `install.sh` を再実行する）
- 更新: `git pull` の後、`install.sh` を再実行する

## 構成

- `bashrc`: 入口（`~/.bashrc` のリンク先）
- `bash/`
  - `common.sh`: 共通の設定
  - `git.sh`: Git の短縮コマンド
  - `prompt.sh`: プロンプト
  - `wsl.sh`: WSL だけで読み込む設定
- `tmux.conf`: tmux の設定（`~/.tmux.conf` のリンク先）
- `install.sh`: 導入

その端末だけの設定や、公開できない値は `~/.bashrc.local` と `~/.tmux.conf.local` に書く（あれば読み込む）。

## tmux の prefix を端末ごとに変える

SSH 先の tmux と区別したいときは、片方だけ変える。例えば `Ctrl+a` にする場合:

```sh
echo 'set -g prefix C-a' >> ~/.tmux.conf.local
tmux source-file ~/.tmux.conf              # 動作中の tmux に反映
```

- 戻すときは、その行を消して再読み込みする
- `C-h` `C-l` `C-r` は、下のキー操作と重なるので避ける
- 両方が同じ prefix のままでも、2回押すと SSH 先の tmux に届く

## tmux のキー操作（prefix の初期値は Ctrl+s）

| キー | 動作 |
|---|---|
| prefix + `\|` / `-` | 左右 / 上下に分割 |
| prefix + `h` `j` `k` `l` | ペイン移動 |
| prefix + `H` `J` `K` `L` | ペインのサイズ変更（連続入力可） |
| prefix + `c` | 新しいタブ |
| prefix + `Ctrl+h` / `Ctrl+l` | 前 / 次のタブ（連続入力可） |
| prefix + `[` | コピーモード（`q` で終了） |
| コピーモードで `v` / `R` | 選択 / 矩形選択の切替 |
| コピーモードで `y`, `Enter` / `Y` | 選択範囲をコピー / 1行コピー |
| prefix + `r` | 設定の再読み込み |
| prefix + `S` / `Ctrl+r` | 状態を保存 / 復元 |
| prefix + `U` | プラグインの更新 |

- WSL では、`y` と `Enter` で Windows のクリップボードにも入る
- 状態は15分ごとに自動保存し、tmux の起動時に自動で復元する

## 起動・停止

- 起動: `tmux`、離れる: prefix + `d`、戻る: `tmux attach`
- 停止: `tmux kill-server`（全セッションが終了する。先に prefix + `S` で保存する）
- WSL では、端末を開くと動作中の tmux に自動で接続する

## 元に戻す

```sh
rm ~/.bashrc ~/.tmux.conf                  # リンクだけが消える
mv ~/.bashrc.<日時>.bak ~/.bashrc          # 退避した設定を戻す
mv ~/.tmux.conf.<日時>.bak ~/.tmux.conf
```

- その後、端末を開き直し、tmux を再起動する
- プラグインも不要なら `~/.tmux/plugins/` を削除する
