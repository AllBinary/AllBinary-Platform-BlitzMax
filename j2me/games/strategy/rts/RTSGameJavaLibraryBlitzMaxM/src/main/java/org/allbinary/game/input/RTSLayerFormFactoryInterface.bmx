' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses ScrollSelectionForm RTSLayer

Interface RTSLayerFormFactoryInterface
    Method getInstance:ScrollSelectionForm(rtsLayer_l:RTSLayer)
End Interface

Type RTSLayerFormFactoryInterface_S
    Global jinst:RTSLayerFormFactoryInterface_S

    Function jc:RTSLayerFormFactoryInterface_S()
        If jinst = Null Then
            jinst = New RTSLayerFormFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

