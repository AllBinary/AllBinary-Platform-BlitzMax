' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses Visitor SelectedRTSLayersPlayerGameInput

Interface SelectRTSLayerVisitorFactoryInterface
    Method create:Visitor(selectedRTSLayersPlayerGameInput_l:SelectedRTSLayersPlayerGameInput)
End Interface

Type SelectRTSLayerVisitorFactoryInterface_S
    Global jinst:SelectRTSLayerVisitorFactoryInterface_S

    Function jc:SelectRTSLayerVisitorFactoryInterface_S()
        If jinst = Null Then
            jinst = New SelectRTSLayerVisitorFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

