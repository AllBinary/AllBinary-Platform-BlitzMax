' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTableInterface CommonStrings TagStrings RuntimeException Exception

Type ModifyTable Extends JObject Implements ModifyTableInterface
    Field commonStrings_t:CommonStrings
    Field tagStrings_t:TagStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ModifyTable()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.tagStrings_t = TagStrings_S.getInstance()
    End Method

    Method jinit_ModifyTable:ModifyTable()
        Self.jfields_ModifyTable()
        Return Self
    End Method
    

    Method insert:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method delete_:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method update:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type ModifyTable_S
    Global jinst:ModifyTable_S

    Function jc:ModifyTable_S()
        If jinst = Null Then
            jinst = New ModifyTable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

