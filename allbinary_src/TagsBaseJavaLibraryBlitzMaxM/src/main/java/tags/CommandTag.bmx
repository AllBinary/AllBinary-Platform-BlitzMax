' Generated Code Do Not Modify
' package tags
' juses CustomTagSupport TagStrings

Type CommandTag Extends CustomTagSupport
    ' tagStrings is the field of CustomTagSupport
    Field command_CommandTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommandTag()
        Self.tagStrings_t = TagStrings_S.getInstance()
    End Method
    

    Method jinit_CommandTag:CommandTag()
        Self.jinit_CustomTagSupport()
        Self.jfields_CommandTag()
        Return Self
    End Method
    

    Method setCommand(command:String)
        Self.command_CommandTag = command
    End Method
    

    Method getCommand:String()
        Return Self.command_CommandTag
    End Method
End Type

Type CommandTag_S
    Global jinst:CommandTag_S

    Function jc:CommandTag_S()
        If jinst = Null Then
            jinst = New CommandTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

