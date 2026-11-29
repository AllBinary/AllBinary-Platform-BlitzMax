' Generated Code Do Not Modify
' package admin.taghelpers
' juses BasicTableInterface CommonStrings RuntimeException Exception

Type BasicTable Extends JObject Implements BasicTableInterface
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicTable()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_BasicTable:BasicTable()
        Self.jfields_BasicTable()
        Return Self
    End Method
    

    Method drop:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method create:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method restore:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method backup:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type BasicTable_S
    Global jinst:BasicTable_S

    Function jc:BasicTable_S()
        If jinst = Null Then
            jinst = New BasicTable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

