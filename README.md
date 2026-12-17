# WebDataGrid: セル編集後にサーバーイベント処理を実施する

WebDataGrid でセルを編集し終えたときに、サーバー側の `RowUpdating` イベントと `RowUpdated` イベントを発生させるサンプルです (Visual Basic)。
セル編集のクライアントイベント `ExitedEditMode` をハンドルし、その中で EditingCore の `commit()` を呼び出します。セルの値が編集前と変わっていれば、サーバー側のイベントが呼び出されます。

詳しい解説は、KB 記事「[WebDataGrid: セル編集後にサーバーイベント処理を実施する](https://kb.jp.infragistics.com/?p=7219)」を参照してください。

## ポイント

- [Default.aspx](WebSite13/Default.aspx): `CellEditingClientEvents` の `ExitedEditMode` に、`commit()` を呼び出す JavaScript 関数 `WebDataGrid1_CellEditing_ExitedEditMode` を指定しています。
- [Default.aspx.vb](WebSite13/Default.aspx.vb): `WebDataGrid1_RowUpdating` と `WebDataGrid1_RowUpdated` が、`commit()` の結果として呼び出されるサーバー側のイベントです。

## 実行方法

Visual Studio でソリューション `WebSite13.sln` を開いて実行してください (Web サイト形式です)。
ターゲットフレームワークは .NET Framework 4.8 です。Infragistics の ASP.NET コントロール (バージョン 21.1) がインストールされている必要があります。

## ライセンス

このリポジトリは Unlicense で公開されています。詳細は [LICENSE](LICENSE) を参照してください。
