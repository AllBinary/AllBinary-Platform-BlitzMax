' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses RTSFormInput WaypointRTSFormInput UnitRTSFormInput Group GeographicMapCompositeInterface BasicGeographicMap AllBinaryGameLayerManager Exception ScrollSelectionForm CollidableDestroyableDamageableLayer RTSPlayerLayerInterface AllBinaryLayerManager GPoint CommonStrings CommonLabels ABCustomItem

Type CompositeRTSFormInput Extends RTSFormInput
    Field rtsFormInputArray_CompositeRTSFormInput:RTSFormInput[]
    Field itemIndex_CompositeRTSFormInput:Int[]
    Field isPrimaryWaypointCreator_CompositeRTSFormInput:Int
    

    Method jinit_CompositeRTSFormInput:CompositeRTSFormInput(groupInterface:Group[], isPrimaryWaypointCreator:Int, itemIndex:Int[])
        Self.jinit_RTSFormInput(groupInterface)
        Self.itemIndex_CompositeRTSFormInput = itemIndex
        Self.isPrimaryWaypointCreator_CompositeRTSFormInput = isPrimaryWaypointCreator
        Self.rtsFormInputArray_CompositeRTSFormInput = New RTSFormInput[2]
        Self.rtsFormInputArray_CompositeRTSFormInput[0] = New WaypointRTSFormInput.jinit_WaypointRTSFormInput(Self.groupInterfaceArray, isPrimaryWaypointCreator)
        Self.rtsFormInputArray_CompositeRTSFormInput[1] = New UnitRTSFormInput.jinit_UnitRTSFormInput(Self.groupInterfaceArray)
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Super.setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(allBinaryGameLayerManager_l)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Local size:Int = Self.rtsFormInputArray_CompositeRTSFormInput.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.rtsFormInputArray_CompositeRTSFormInput[index].setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
                index :+ 1
            Wend
        End If
    End Method
    

    Method processAtPoint(associatedRtsLayer:CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, point:GPoint)
        Local scrollSelectionForm_l:ScrollSelectionForm = ScrollSelectionForm(rtsPlayerLayerInterface_l.getCurrentScrollSelectionForm())
        Local index:Int = scrollSelectionForm_l.getSelectedIndexForPoint(point)
        If Self.isStickyItemSelected() And (associatedRtsLayer = CollidableDestroyableDamageableLayer_S.getNullInstance()) Then
            If Self.getSelectedStickyItemIndex() <= Self.itemIndex_CompositeRTSFormInput[0] Then
                Self.rtsFormInputArray_CompositeRTSFormInput[0].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface_l, layerManager, point)
            End If
        ElseIf index > Self.itemIndex_CompositeRTSFormInput[0] Then
            Self.rtsFormInputArray_CompositeRTSFormInput[1].processAtPoint(associatedRtsLayer, rtsPlayerLayerInterface_l, layerManager, point)
        End If
    End Method
    

    Method processGameSpecific(associatedRtsLayer:CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, item:ABCustomItem, index:Int)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Self.logUtil_t.putF(((CommonLabels_S.getInstance().INDEX_LABEL + String(index)) + " > ") + String(Self.itemIndex_CompositeRTSFormInput[0]), Self, commonStrings_l.PROCESS_t)
        If Self.isStickyItemSelected() And (associatedRtsLayer = CollidableDestroyableDamageableLayer_S.getNullInstance()) Then
            If Self.getSelectedStickyItemIndex() <= Self.itemIndex_CompositeRTSFormInput[0] Then
                Self.rtsFormInputArray_CompositeRTSFormInput[0].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface_l, layerManager, item, index)
            End If
        ElseIf index > Self.itemIndex_CompositeRTSFormInput[0] Then
            Self.rtsFormInputArray_CompositeRTSFormInput[1].processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface_l, layerManager, item, index)
        End If
    End Method
    

    Method processSticky:Int(associatedRtsLayer:CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, point:GPoint)
        Return Self.rtsFormInputArray_CompositeRTSFormInput[0].processSticky(associatedRtsLayer, rtsPlayerLayerInterface_l, layerManager, point)
    End Method
    

    Method processStickyGameSpecific(associatedRtsLayer:CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, item:ABCustomItem, index:Int)
        Self.rtsFormInputArray_CompositeRTSFormInput[0].processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface_l, layerManager, item, index)
    End Method
    

    Method getSelectedStickyItemIndex:Int()
        Return Self.rtsFormInputArray_CompositeRTSFormInput[0].getSelectedStickyItemIndex()
    End Method
    

    Method isStickyItemSelected:Int()
        Return Self.rtsFormInputArray_CompositeRTSFormInput[0].isStickyItemSelected()
    End Method
    

    Method setStickyItemSelected(stickyItemSelected:Int)
        Self.rtsFormInputArray_CompositeRTSFormInput[0].setStickyItemSelected(stickyItemSelected)
    End Method
    

    Method getSelectedStickyItem:ABCustomItem()
        Return Self.rtsFormInputArray_CompositeRTSFormInput[0].getSelectedStickyItem()
    End Method
    

    Method setSelectedStickyItem(selectedStickyItem:ABCustomItem)
        Self.rtsFormInputArray_CompositeRTSFormInput[0].setSelectedStickyItem(selectedStickyItem)
    End Method
End Type

Type CompositeRTSFormInput_S
    Global jinst:CompositeRTSFormInput_S

    Function jc:CompositeRTSFormInput_S()
        If jinst = Null Then
            jinst = New CompositeRTSFormInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

