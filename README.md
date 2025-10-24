# 準備その1. Makefileの使い方

### サンプルコード
```makefile
hoge:
    ls -la
```
- ```hoge:```はタスク名
  - 名前は任意
  - 呼び出すときに使う

- ```ls -la```のところにコマンド群を指定できる
  - ```hoge:```を呼び出すとコマンドが実行される
  
### 呼び出す方法
```Shell
$ make hoge
```
- ```make```にタスク名を付け加えて実行する

# 準備その2. makeコマンドをインストールする

### 以下にアクセス
- <a link="https://gnuwin32.sourceforge.net/packages/make.htm">makeインストール</a>

![make_install](make_install.png)

### make-3.81.exeでやること
- I accept agreementみたいなやつにチェックを入れる
- インストール場所をCドライブ直下に変更

### ユーザー環境変数のPATHを通す
- 口頭で説明する

# makeコマンドでLaravelプロジェクトを立ち上げる

プロジェクトファイルまで移動してから実行すること
```Shell
$ make create-project
```