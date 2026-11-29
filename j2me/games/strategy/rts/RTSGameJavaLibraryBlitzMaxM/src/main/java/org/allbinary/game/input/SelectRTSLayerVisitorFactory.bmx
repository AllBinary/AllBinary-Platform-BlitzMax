' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses SelectRTSLayerVisitorFactoryInterface SelectRTSLayerVisitor Visitor SelectedRTSLayersPlayerGameInput

Type SelectRTSLayerVisitorFactory Extends JObject Implements SelectRTSLayerVisitorFactoryInterface
    

    Method jinit_SelectRTSLayerVisitorFactory:SelectRTSLayerVisitorFactory()
        Return Self
    End Method
    

    Method create:Visitor(selectedRTSLayersPlayerGameInput_l:SelectedRTSLayersPlayerGameInput)
        Return New SelectRTSLayerVisitor.jinit_SelectRTSLayerVisitor()
    End Method
End Type

Type SelectRTSLayerVisitorFactory_S
    Global jinst:SelectRTSLayerVisitorFactory_S
    Field instance:SelectRTSLayerVisitorFactory

    Function jc:SelectRTSLayerVisitorFactory_S()
        If jinst = Null Then
            jinst = New SelectRTSLayerVisitorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SelectRTSLayerVisitorFactory.jinit_SelectRTSLayerVisitorFactory()
    End Method
    

    Function getInstance:SelectRTSLayerVisitorFactory()
        Return SelectRTSLayerVisitorFactory_S.jc().instance
    End Function
End Type

