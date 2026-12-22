' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses GameCommandsFactory Canvas

Type MultiPlayerGameFeatureFactory Extends JObject
    

    Method jinit_MultiPlayerGameFeatureFactory:MultiPlayerGameFeatureFactory()
        Return Self
    End Method
    

    Method addCommands(anyType:Object)
        Local gameCommandsFactory_l:GameCommandsFactory = GameCommandsFactory_S.getInstance()
        Local canvas_l:Canvas = jcast_MultiPlayerGameFeatureFactory_canvas(anyType)
        canvas_l.addCommand(gameCommandsFactory_l.QUIT_COMMAND)
    End Method
End Type

Type MultiPlayerGameFeatureFactory_S
    Global jinst:MultiPlayerGameFeatureFactory_S
    Field instance:MultiPlayerGameFeatureFactory

    Function jc:MultiPlayerGameFeatureFactory_S()
        If jinst = Null Then
            jinst = New MultiPlayerGameFeatureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MultiPlayerGameFeatureFactory.jinit_MultiPlayerGameFeatureFactory()
    End Method
    

    Function getInstance:MultiPlayerGameFeatureFactory()
        Return MultiPlayerGameFeatureFactory_S.jc().instance
    End Function
End Type

Function jcast_MultiPlayerGameFeatureFactory_canvas:Canvas(o:Object)
    Return Canvas(o)
End Function

