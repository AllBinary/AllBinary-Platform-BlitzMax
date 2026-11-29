' Generated Code Do Not Modify
' package admin.taghelpers
' juses TableInterface CommonStrings RuntimeException Exception

Type Table Extends JObject Implements TableInterface
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Table()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_Table:Table()
        Self.jfields_Table()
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

Type Table_S
    Global jinst:Table_S

    Function jc:Table_S()
        If jinst = Null Then
            jinst = New Table_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

