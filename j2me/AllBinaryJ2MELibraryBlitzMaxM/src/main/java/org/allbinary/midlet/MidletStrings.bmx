' Generated Code Do Not Modify
' package org.allbinary.midlet
' juses

Type MidletStrings Extends JObject
    Field COMMAND_ACTION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MidletStrings()
        Self.COMMAND_ACTION = "commandAction"
    End Method

    Method jinit_MidletStrings:MidletStrings()
        Self.jfields_MidletStrings()
        Return Self
    End Method
End Type

Type MidletStrings_S
    Global jinst:MidletStrings_S
    Field instance:MidletStrings

    Function jc:MidletStrings_S()
        If jinst = Null Then
            jinst = New MidletStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MidletStrings.jinit_MidletStrings()
    End Method
    

    Function getInstance:MidletStrings()
        Return MidletStrings_S.jc().instance
    End Function
End Type

