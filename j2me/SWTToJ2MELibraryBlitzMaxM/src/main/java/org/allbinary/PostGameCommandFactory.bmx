' Generated Code Do Not Modify
' package org.allbinary
' juses MultiPlayerGameFeatureFactory MyCanvas

Type PostGameCommandFactory Extends JObject

    Method jinit_PostGameCommandFactory:PostGameCommandFactory()
        Return Self
    End Method
    

    Method addCommands(canvas:MyCanvas)
        MultiPlayerGameFeatureFactory_S.getInstance().addCommands(Canvas(canvas))
    End Method
End Type

Type PostGameCommandFactory_S
    Global jinst:PostGameCommandFactory_S
    Field instance:PostGameCommandFactory

    Function jc:PostGameCommandFactory_S()
        If jinst = Null Then
            jinst = New PostGameCommandFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PostGameCommandFactory.jinit_PostGameCommandFactory()
    End Method
    

    Function getInstance:PostGameCommandFactory()
        Return PostGameCommandFactory_S.jc().instance
    End Function
End Type

