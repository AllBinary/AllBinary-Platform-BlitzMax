' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses RTSLayerFormFactoryInterface RuntimeException ScrollSelectionForm RTSLayer

Type RTSLayerFormFactory Extends JObject Implements RTSLayerFormFactoryInterface

    Method jinit_RTSLayerFormFactory:RTSLayerFormFactory()
        Return Self
    End Method
    

    Method getInstance:ScrollSelectionForm(rtsLayer_l:RTSLayer)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type RTSLayerFormFactory_S
    Global jinst:RTSLayerFormFactory_S

    Function jc:RTSLayerFormFactory_S()
        If jinst = Null Then
            jinst = New RTSLayerFormFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

