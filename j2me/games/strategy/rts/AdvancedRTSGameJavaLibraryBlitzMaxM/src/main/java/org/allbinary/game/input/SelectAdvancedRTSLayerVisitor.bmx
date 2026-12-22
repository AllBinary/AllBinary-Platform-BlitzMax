' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses Visitor SelectedRTSLayersPlayerGameInput CollidableDestroyableDamageableLayer BuildingLayer AdvancedRTSGameLayer AssignWaypointsUtil BasicArrayList RTSLayer UnitLayer NullUtil

Type SelectAdvancedRTSLayerVisitor Extends Visitor
    Field selectedRTSLayersPlayerGameInput_SelectAdvancedRTSLayerVisitor_t:SelectedRTSLayersPlayerGameInput
    

    Method jinit_SelectAdvancedRTSLayerVisitor:SelectAdvancedRTSLayerVisitor(selectedRTSLayersPlayerGameInput_l:SelectedRTSLayersPlayerGameInput)
        Self.jinit_Visitor()
        Self.selectedRTSLayersPlayerGameInput_SelectAdvancedRTSLayerVisitor_t = selectedRTSLayersPlayerGameInput_l
        Return Self
    End Method
    

    Method visit:Object(anyType:Object)
        Local selectedLayer:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(anyType)
        If (selectedLayer <> CollidableDestroyableDamageableLayer_S.getNullInstance()) And (selectedLayer.getType() = BuildingLayer_S.getStaticType()) Then
            Local rtsGameLayer:AdvancedRTSGameLayer = AdvancedRTSGameLayer(selectedLayer)
            Local assignWaypointsUtil_l:AssignWaypointsUtil = AssignWaypointsUtil_S.getInstance()
            Local list:BasicArrayList = Self.selectedRTSLayersPlayerGameInput_SelectAdvancedRTSLayerVisitor_t.getSelectedBasicArrayList()
            Local currentRTSLayer:RTSLayer
            Local unitLayer_l:UnitLayer
            If 1 Then
                Local index:Int = list.size() - 1
                #jl1
                While index >= 0
                currentRTSLayer = jcast_SelectAdvancedRTSLayerVisitor_rtslayer(list.get(index))
                If currentRTSLayer.getType() = UnitLayer_S.getStaticType() Then
                    unitLayer_l = UnitLayer(currentRTSLayer)
                    unitLayer_l.setParentLayer(rtsGameLayer)
                    assignWaypointsUtil_l.set(unitLayer_l, rtsGameLayer)
                End If
                    index :- 1
                Wend
            End If
        End If
        Return NullUtil_S.getInstance().NULL_OBJECT
    End Method
End Type

Type SelectAdvancedRTSLayerVisitor_S
    Global jinst:SelectAdvancedRTSLayerVisitor_S

    Function jc:SelectAdvancedRTSLayerVisitor_S()
        If jinst = Null Then
            jinst = New SelectAdvancedRTSLayerVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_SelectAdvancedRTSLayerVisitor_rtslayer:RTSLayer(o:Object)
    Return RTSLayer(o)
End Function

