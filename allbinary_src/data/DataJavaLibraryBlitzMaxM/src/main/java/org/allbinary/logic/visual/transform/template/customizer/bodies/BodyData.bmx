' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.bodies
' juses

Type BodyData Extends JObject
    Field NAME:String
    Field VIEWNAMEKEY:String
    Field MIN:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BodyData()
        Self.NAME = "BODY_NAME"
        Self.VIEWNAMEKEY = "Body"
        Self.MIN = 0
    End Method
    

    Method jinit_BodyData:BodyData()
        Self.jfields_BodyData()
        Return Self
    End Method
End Type

Type BodyData_S
    Global jinst:BodyData_S
    Field instance:BodyData

    Function jc:BodyData_S()
        If jinst = Null Then
            jinst = New BodyData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BodyData.jinit_BodyData()
    End Method
    

    Function getInstance:BodyData()
        Return BodyData_S.jc().instance
    End Function
End Type

