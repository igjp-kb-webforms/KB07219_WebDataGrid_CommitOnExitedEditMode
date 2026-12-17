
Imports System.Data

Partial Class _Default
    Inherits System.Web.UI.Page

    Private Sub _Default_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Session("Data") Is Nothing Then
            Session("Data") = getData(5)
        End If

        Me.WebDataGrid1.DataSource = Session("Data")
    End Sub

    Private Function getData(ByVal count As Integer) As DataTable
        Dim PrimaryColumn As DataColumn() = New DataColumn(0) {}
        Dim dt As DataTable = New DataTable()
        PrimaryColumn(0) = dt.Columns.Add("ID", GetType(Integer))
        dt.Columns.Add("Name", GetType(String))
        dt.Columns.Add("Age", GetType(Integer))
        dt.Columns.Add("HomeTown", GetType(String))
        dt.Columns.Add("IsChecked", GetType(Boolean))

        If count > 0 Then

            For i As Integer = 0 To count - 1
                dt.Rows.Add(i, "Name" & i.ToString(), 25, "Pref", False)
            Next
        End If

        dt.PrimaryKey = PrimaryColumn
        Return dt
    End Function
    Protected Sub WebDataGrid1_RowUpdated(sender As Object, e As Infragistics.Web.UI.GridControls.RowUpdatedEventArgs) Handles WebDataGrid1.RowUpdated
        Dim rowId = DirectCast(e.RowID.Values(0)(0), Integer)
    End Sub
    Protected Sub WebDataGrid1_RowUpdating(sender As Object, e As Infragistics.Web.UI.GridControls.RowUpdatingEventArgs) Handles WebDataGrid1.RowUpdating
        ' 更新行のキー
        ' e.Row.DataKey(0)
    End Sub
End Class
