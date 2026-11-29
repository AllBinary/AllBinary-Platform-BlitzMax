' Generated Code Do Not Modify
' package admin.taghelpers
' juses Exception

Interface BasicTableInterface
    Method drop:String()
    Method create:String()
    Method restore:String()
    Method backup:String()
End Interface

Type BasicTableInterface_S
    Global jinst:BasicTableInterface_S

    Function jc:BasicTableInterface_S()
        If jinst = Null Then
            jinst = New BasicTableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

