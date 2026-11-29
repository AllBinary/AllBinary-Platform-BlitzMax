' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses JInteger PointFactory GPoint

Type GameGlobalsFactory Extends JObject
    Field newCanvas:Int
    Field newDisplaybleTime:Long
    Field point:GPoint

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameGlobalsFactory()
        Self.newCanvas = True
        Self.newDisplaybleTime = Long(JInteger_S.jc().MIN_VALUE)
        Self.point = PointFactory_S.getInstance().ZERO_ZERO
    End Method

    Method jinit_GameGlobalsFactory:GameGlobalsFactory()
        Self.jfields_GameGlobalsFactory()
        Return Self
    End Method
End Type

Type GameGlobalsFactory_S
    Global jinst:GameGlobalsFactory_S
    Field instance:GameGlobalsFactory

    Function jc:GameGlobalsFactory_S()
        If jinst = Null Then
            jinst = New GameGlobalsFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameGlobalsFactory.jinit_GameGlobalsFactory()
    End Method
    

    Function getInstance:GameGlobalsFactory()
        Return GameGlobalsFactory_S.jc().instance
    End Function
End Type

