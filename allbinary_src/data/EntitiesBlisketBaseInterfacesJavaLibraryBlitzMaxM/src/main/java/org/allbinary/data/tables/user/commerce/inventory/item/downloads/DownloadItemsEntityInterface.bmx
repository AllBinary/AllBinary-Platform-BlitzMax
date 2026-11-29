' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.downloads
' juses BasicDataTableInterface BasicArrayList HashMap

Interface DownloadItemsEntityInterface Extends BasicDataTableInterface
    Method delete_(value:String)
    Method insert(values:BasicArrayList)
    Method update(updatedValues:HashMap)
End Interface

Type DownloadItemsEntityInterface_S
    Global jinst:DownloadItemsEntityInterface_S

    Function jc:DownloadItemsEntityInterface_S()
        If jinst = Null Then
            jinst = New DownloadItemsEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

