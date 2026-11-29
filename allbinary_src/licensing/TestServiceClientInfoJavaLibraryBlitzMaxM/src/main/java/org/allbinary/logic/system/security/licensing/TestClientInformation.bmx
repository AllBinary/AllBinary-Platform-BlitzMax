' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses AbeClientInformation

Type TestClientInformation Extends AbeClientInformation
    

    Method jinit_TestClientInformation:TestClientInformation()
        Self.jinit_AbeClientInformation("Test App Name", "0.0.1", "Test App Name 0.0.1", "TA")
        Return Self
    End Method
End Type

Type TestClientInformation_S
    Global jinst:TestClientInformation_S

    Function jc:TestClientInformation_S()
        If jinst = Null Then
            jinst = New TestClientInformation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

