' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses Feature

Type GraphicsFeature Extends Feature
    

    Method jinit_GraphicsFeature:GraphicsFeature(name:String)
        Self.jinit_Feature(name)
        Return Self
    End Method
End Type

Type GraphicsFeature_S
    Global jinst:GraphicsFeature_S

    Function jc:GraphicsFeature_S()
        If jinst = Null Then
            jinst = New GraphicsFeature_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

