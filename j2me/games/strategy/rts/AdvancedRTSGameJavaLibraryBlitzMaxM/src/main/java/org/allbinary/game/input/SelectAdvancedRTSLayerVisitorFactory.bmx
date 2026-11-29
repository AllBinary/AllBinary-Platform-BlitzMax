' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses SelectRTSLayerVisitorFactoryInterface SelectAdvancedRTSLayerVisitor Visitor SelectedRTSLayersPlayerGameInput

Type SelectAdvancedRTSLayerVisitorFactory Extends JObject Implements SelectRTSLayerVisitorFactoryInterface
    

    Method jinit_SelectAdvancedRTSLayerVisitorFactory:SelectAdvancedRTSLayerVisitorFactory()
        Return Self
    End Method
    

    Method create:Visitor(selectedRTSLayersPlayerGameInput_l:SelectedRTSLayersPlayerGameInput)
        Return New SelectAdvancedRTSLayerVisitor.jinit_SelectAdvancedRTSLayerVisitor(selectedRTSLayersPlayerGameInput_l)
    End Method
End Type

Type SelectAdvancedRTSLayerVisitorFactory_S
    Global jinst:SelectAdvancedRTSLayerVisitorFactory_S
    Field instance:SelectAdvancedRTSLayerVisitorFactory

    Function jc:SelectAdvancedRTSLayerVisitorFactory_S()
        If jinst = Null Then
            jinst = New SelectAdvancedRTSLayerVisitorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SelectAdvancedRTSLayerVisitorFactory.jinit_SelectAdvancedRTSLayerVisitorFactory()
    End Method
    

    Function getInstance:SelectAdvancedRTSLayerVisitorFactory()
        Return SelectAdvancedRTSLayerVisitorFactory_S.jc().instance
    End Function
End Type

