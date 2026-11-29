' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses Canvas Graphics

Type GameFeatureCanvas Extends Canvas
    

    Method jinit_GameFeatureCanvas:GameFeatureCanvas()
        Self.jinit_Canvas()
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
End Type

Type GameFeatureCanvas_S
    Global jinst:GameFeatureCanvas_S

    Function jc:GameFeatureCanvas_S()
        If jinst = Null Then
            jinst = New GameFeatureCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

