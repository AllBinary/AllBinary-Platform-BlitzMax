' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.quoterequest
' juses BasicDataTableInterface QuoteRequest Exception BasicArrayList HashMap

Interface QuoteRequestEntityInterface Extends BasicDataTableInterface
    Method get:QuoteRequest(userName:String, id:Int)
    Method getIds:BasicArrayList(userName:String)
    Method deleteWhere(key:String, value:String)
    Method insert(values:BasicArrayList)
    Method update(userName:String, updatedValues:HashMap)
End Interface

Type QuoteRequestEntityInterface_S
    Global jinst:QuoteRequestEntityInterface_S

    Function jc:QuoteRequestEntityInterface_S()
        If jinst = Null Then
            jinst = New QuoteRequestEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

