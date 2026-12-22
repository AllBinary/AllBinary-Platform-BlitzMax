' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses LogUtil GroupCommonFactory StdUtil ABHashtable CollidableDestroyableDamageableLayer Group SimpleGeographicMapCellPositionFactory GeographicMapCellPosition ABCustomItem DirectionFactory AllBinaryGameLayerManager Exception ScrollSelectionForm RTSPlayerLayerInterface AllBinaryLayerManager GPoint StringMaker StringUtil LayerInterfaceFactoryImageItem LayerInterfaceFactoryInterface RTSLayer

Type RTSFormInput Extends JObject
    Field logUtil_t:LogUtil
    Field groupCommonFactory_RTSFormInput_t:GroupCommonFactory
    Field hashtable_RTSFormInput_t:ABHashtable
    Field newUnconstructedRTSLayerInterfaceArray:CollidableDestroyableDamageableLayer[]
    Field groupInterfaceArray:Group[]
    Field selectedGeographicCellPosition_RTSFormInput:GeographicMapCellPosition
    Field stickyItemSelected_RTSFormInput:Int
    Field selectedStickyItemIndex_RTSFormInput:Int
    Field selectedStickyItem_RTSFormInput:ABCustomItem

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RTSFormInput()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.groupCommonFactory_RTSFormInput_t = GroupCommonFactory_S.getInstance()
        Self.hashtable_RTSFormInput_t = StdUtil_S.getInstance().createHashtable()
        Self.newUnconstructedRTSLayerInterfaceArray = New CollidableDestroyableDamageableLayer[7]
        Self.selectedGeographicCellPosition_RTSFormInput = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Self.selectedStickyItem_RTSFormInput = ABCustomItem_S.getNullInstance()
    End Method
    

    Method jinit_RTSFormInput:RTSFormInput(groupInterfaceArray:Group[])
        Self.jfields_RTSFormInput()
        Local size:Int = Self.newUnconstructedRTSLayerInterfaceArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.newUnconstructedRTSLayerInterfaceArray[index] = CollidableDestroyableDamageableLayer_S.getNullInstance()
                index :+ 1
            Wend
        End If
        Self.groupInterfaceArray = groupInterfaceArray
        Local jhaN84601:String = DirectionFactory_S.getInstance().NAME; Self.hashtable_RTSFormInput_t.put(jhaN84601, DirectionFactory_S.getInstance().DOWN)
        If groupInterfaceArray <> Null Then
            Self.hashtable_RTSFormInput_t.put(Self.groupCommonFactory_RTSFormInput_t.ID, groupInterfaceArray)
        End If
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
    End Method
    

    Method processAtPoint(associatedRtsLayer:CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, point:GPoint)
        Local index:Int = Self.getIndexAt(rtsPlayerLayerInterface_l, point)
        If index < 0 Then
            Return
        End If
        Local scrollSelectionForm_l:ScrollSelectionForm = ScrollSelectionForm(rtsPlayerLayerInterface_l.getCurrentScrollSelectionForm())
        Local item:ABCustomItem = scrollSelectionForm_l.get(index)
        If item = Null Then
            Return
        End If
        Self.processGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface_l, layerManager, item, index)
    End Method
    

    Method process(layerManager:AllBinaryLayerManager)
        Self.setAllBinaryGameLayerManager(AllBinaryGameLayerManager(layerManager))
    End Method
    

    Method processGameSpecific(associatedRtsLayer:CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, item:ABCustomItem, index:Int)
    End Method
    

    Method processSticky:Int(associatedRtsLayer:CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, point:GPoint)
        Local index:Int = Self.getIndexAt(rtsPlayerLayerInterface_l, point)
        If index < 0 Then
            Return False
        End If
        Local scrollSelectionForm_l:ScrollSelectionForm = ScrollSelectionForm(rtsPlayerLayerInterface_l.getCurrentScrollSelectionForm())
        Local item:ABCustomItem = scrollSelectionForm_l.get(index)
        If item = Null Then
            Return False
        End If
        Self.processStickyGameSpecific(associatedRtsLayer, rtsPlayerLayerInterface_l, layerManager, item, index)
        Return True
    End Method
    

    Method processStickyGameSpecific(associatedRtsLayer:CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, item:ABCustomItem, index:Int)
    End Method
    

    Method getItemAt:ABCustomItem(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, point:GPoint)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Point: ").append(StringUtil_S.getInstance().toString(point)).toString(), Self, "getItemAt")
        Local scrollSelectionForm_l:ScrollSelectionForm = ScrollSelectionForm(rtsPlayerLayerInterface_l.getCurrentScrollSelectionForm())
        Return scrollSelectionForm_l.getSelectedItem(point)
    End Method
    

    Method getIndexAt:Int(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, point:GPoint)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Point: ").append(StringUtil_S.getInstance().toString(point)).toString(), Self, "getItemAt")
        Local scrollSelectionForm_l:ScrollSelectionForm = ScrollSelectionForm(rtsPlayerLayerInterface_l.getCurrentScrollSelectionForm())
        Return scrollSelectionForm_l.getSelectedIndexForPoint(point)
    End Method
    

    Method getInstance:CollidableDestroyableDamageableLayer(layerManager:AllBinaryLayerManager, aItem:ABCustomItem, geographicMapCellPosition_l:GeographicMapCellPosition)
        Local item:LayerInterfaceFactoryImageItem = LayerInterfaceFactoryImageItem(aItem)
        Local layerInterfaceFactoryInterface_l:LayerInterfaceFactoryInterface = item.getLayerInterfaceFactoryInterface()
        Local cellPoint:GPoint = geographicMapCellPosition_l.getPoint()
        If layerInterfaceFactoryInterface_l <> Null Then
            Self.hashtable_RTSFormInput_t.put(AllBinaryGameLayerManager_S.jc().ID, layerManager)
            Local jhaN86908:ABHashtable = Self.getHashtable(); Local jhaN86919:Int = cellPoint.getX(); Local jhaN86935:Int = cellPoint.getY(); Return RTSLayer(layerInterfaceFactoryInterface_l.getNextInstance(jhaN86908, jhaN86919, jhaN86935, cellPoint.getZ()))
        End If
        Return CollidableDestroyableDamageableLayer_S.getNullInstance()
    End Method
    

    Method getSelectedGeographicCellPosition:GeographicMapCellPosition()
        Return Self.selectedGeographicCellPosition_RTSFormInput
    End Method
    

    Method setSelectedGeographicCellPosition(selectedGeographicCellPosition:GeographicMapCellPosition)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Selected GeographicMapCellPosition: ").append(selectedGeographicCellPosition.toString()).toString(), Self, "setSelectedGeographicCellPosition")
        Self.selectedGeographicCellPosition_RTSFormInput = selectedGeographicCellPosition
    End Method
    

    Method isStickyItemSelected:Int()
        Return Self.stickyItemSelected_RTSFormInput
    End Method
    

    Method setStickyItemSelected(stickyItemSelected:Int)
        Self.stickyItemSelected_RTSFormInput = stickyItemSelected
    End Method
    

    Method getSelectedStickyItem:ABCustomItem()
        Return Self.selectedStickyItem_RTSFormInput
    End Method
    

    Method setSelectedStickyItem(selectedStickyItem:ABCustomItem)
        Self.selectedStickyItem_RTSFormInput = selectedStickyItem
    End Method
    

    Method getSelectedStickyItemIndex:Int()
        Return Self.selectedStickyItemIndex_RTSFormInput
    End Method
    

    Method setSelectedStickyItemIndex(selectedStickyItemIndex:Int)
        Self.selectedStickyItemIndex_RTSFormInput = selectedStickyItemIndex
    End Method
    

    Method getHashtable:ABHashtable()
        Return Self.hashtable_RTSFormInput_t
    End Method
End Type

Type RTSFormInput_S
    Global jinst:RTSFormInput_S

    Function jc:RTSFormInput_S()
        If jinst = Null Then
            jinst = New RTSFormInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

