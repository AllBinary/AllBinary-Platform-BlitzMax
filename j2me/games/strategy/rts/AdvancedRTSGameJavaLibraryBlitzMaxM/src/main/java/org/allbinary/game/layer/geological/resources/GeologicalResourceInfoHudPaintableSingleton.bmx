' Generated Code Do Not Modify
' package org.allbinary.game.layer.geological.resources
' juses GeologicalResourceInfoHudPaintable

Type GeologicalResourceInfoHudPaintableSingleton Extends JObject

    Method jinit_GeologicalResourceInfoHudPaintableSingleton:GeologicalResourceInfoHudPaintableSingleton()
        Return Self
    End Method
End Type

Type GeologicalResourceInfoHudPaintableSingleton_S
    Global jinst:GeologicalResourceInfoHudPaintableSingleton_S
    Field instance:GeologicalResourceInfoHudPaintable

    Function jc:GeologicalResourceInfoHudPaintableSingleton_S()
        If jinst = Null Then
            jinst = New GeologicalResourceInfoHudPaintableSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GeologicalResourceInfoHudPaintable.jinit_GeologicalResourceInfoHudPaintable()
    End Method
    

    Function getInstance:GeologicalResourceInfoHudPaintable()
        Return GeologicalResourceInfoHudPaintableSingleton_S.jc().instance
    End Function
End Type

