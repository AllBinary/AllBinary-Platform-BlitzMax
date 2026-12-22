' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PlayerGameInput GameInputProcessor InputFactory BasicArrayList Features InputFeatureFactory BasicArrayListD BasicArrayListUtil RTSPlayerLayerInterface Visitor GameNotificationEvent SmallIntegerSingletonFactory BasicColorFactory RTSGameStrings BooleanFactory RTSLayerInfoPaintable SelectRTSLayerVisitorFactoryInterface GeographicMapCompositeInterface BasicGeographicMap AllBinaryGameLayerManager Exception RTSLayer Capital ErrorSound GameNotificationEventHandler UpgradeSound RTSPlayerGameInput DowngradeSound Canvas SelectedRTSLayersPlayerUpgradeGameInputProcessor SelectedRTSLayersPlayerDowngradeGameInputProcessor GameInputProcessorUtil GameKeyEvent AllBinaryLayerManager CollidableDestroyableDamageableLayer StringMaker

Type SelectedRTSLayersPlayerGameInput Extends PlayerGameInput
    Field inputProcessorArray:GameInputProcessor[]
    Field list_SelectedRTSLayersPlayerGameInput_t:BasicArrayList
    Field isSingleKeyProcessing:Int
    Field selectedRTSLayersList_SelectedRTSLayersPlayerGameInput:BasicArrayList
    Field preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput:BasicArrayList
    Field paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput:BasicArrayList
    Field rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput_t:RTSPlayerLayerInterface
    Field selectRTSLayerVisitorInterface_SelectedRTSLayersPlayerGameInput:Visitor
    Field upgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput:GameNotificationEvent
    Field noMoneyGameNotificationEvent_SelectedRTSLayersPlayerGameInput:GameNotificationEvent
    Field downgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput:GameNotificationEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SelectedRTSLayersPlayerGameInput()
        Self.inputProcessorArray = New GameInputProcessor[InputFactory_S.getInstance().MAX]
        Self.isSingleKeyProcessing = Features_S.getInstance().isFeature(InputFeatureFactory_S.getInstance().SINGLE_KEY_REPEAT_PRESS) Or Features_S.getInstance().isFeature(InputFeatureFactory_S.getInstance().SINGLE_KEY_PRESS)
        Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput = New BasicArrayListD.jinit_BasicArrayListD()
        Self.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = New BasicArrayListD.jinit_BasicArrayListD()
        Self.paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = BasicArrayListUtil_S.getInstance().getImmutableInstance()
    End Method
    

    Method jinit_SelectedRTSLayersPlayerGameInput:SelectedRTSLayersPlayerGameInput(towerInfoPaintable:RTSLayerInfoPaintable, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, list:BasicArrayList, playerInputId:Int, selectRTSLayerVisitorFactoryInterface_l:SelectRTSLayerVisitorFactoryInterface)
        Self.jinit_PlayerGameInput(list, New BasicArrayListD.jinit_BasicArrayListD(), playerInputId)
        Self.jfields_SelectedRTSLayersPlayerGameInput()
        Self.initInputProcessors()
        Self.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput_t = rtsPlayerLayerInterface_l
        Self.list_SelectedRTSLayersPlayerGameInput_t = list
        Self.selectRTSLayerVisitorInterface_SelectedRTSLayersPlayerGameInput = selectRTSLayerVisitorFactoryInterface_l.create(Self)
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        Local basicColorFactory_l:BasicColorFactory = BasicColorFactory_S.getInstance()
        Local jhaN90086:String = RTSGameStrings_S.getInstance().UPGRADE; Local jhaN90110:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.upgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN90086, jhaN90110, basicColorFactory_l.PINK, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN90211:String = RTSGameStrings_S.getInstance().NO_MONEY; Local jhaN90235:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.noMoneyGameNotificationEvent_SelectedRTSLayersPlayerGameInput = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN90211, jhaN90235, basicColorFactory_l.PINK, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN90336:String = RTSGameStrings_S.getInstance().DOWNGRADE; Local jhaN90360:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.downgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN90336, jhaN90360, basicColorFactory_l.PINK, BooleanFactory_S.getInstance().FALSE_)
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(allBinaryGameLayerManager_l)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Self.upgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.noMoneyGameNotificationEvent_SelectedRTSLayersPlayerGameInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.downgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    End Method
    

    Method isSelected:Int(rtsLayer_l:RTSLayer)
        If Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.contains(rtsLayer_l) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method upgrade()
        Local anyChanged:Int = False
        If 1 Then
            Local index:Int = Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() - 1
            #jl1
            While index >= 0
            Local rtsLayer_l:RTSLayer = RTSLayer(Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.get(index))
            If rtsLayer_l.isUpgradeable() Then
                Local capital_l:Capital = Self.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput_t.getCapital()
                Local upgradeCost:Int = rtsLayer_l.getUpgradeCost()
                If upgradeCost <= capital_l.getTotalMoney() Then
                    anyChanged = True
                    Self.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput_t.add(UpgradeSound_S.getInstance())
                    rtsLayer_l.upgrade()
                    capital_l.removeMoney(upgradeCost)
                    If (Not Self.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput_t.implmentsArtificialIntelligenceCompositeInterface()) Then
                        GameNotificationEventHandler_S.getInstance().fireEvent(Self.upgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput)
                    End If
                Else
                    Self.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput_t.add(ErrorSound_S.getInstance())
                    If (Not Self.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput_t.implmentsArtificialIntelligenceCompositeInterface()) Then
                        GameNotificationEventHandler_S.getInstance().fireEvent(Self.noMoneyGameNotificationEvent_SelectedRTSLayersPlayerGameInput)
                    End If
                End If
            End If
                index :- 1
            Wend
        End If
        If anyChanged Then
            Local rtsPlayerGameInput_l:RTSPlayerGameInput = (RTSPlayerGameInput(Self.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput_t.getPlayerGameInput()))
            rtsPlayerGameInput_l.updatePaintable()
        End If
    End Method
    

    Method downgrade()
        Local anyChanged:Int = False
        If 1 Then
            Local index:Int = Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size()
            #jl2
            While JR.preAddI(index, -1) >= 0
            Local rtsLayer_l:RTSLayer = RTSLayer(Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.get(index))
            If rtsLayer_l.isDowngradeable() Then
                anyChanged = True
                Self.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput_t.add(DowngradeSound_S.getInstance())
                Local downgradeCost:Int = rtsLayer_l.getDowngradeCost()
                rtsLayer_l.downgrade()
                Local capital_l:Capital = Self.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput_t.getCapital()
                capital_l.addMoney(downgradeCost)
                If (Not Self.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput_t.implmentsArtificialIntelligenceCompositeInterface()) Then
                    GameNotificationEventHandler_S.getInstance().fireEvent(Self.downgradeGameNotificationEvent_SelectedRTSLayersPlayerGameInput)
                End If
            End If
            Wend
        End If
        If anyChanged Then
            Local rtsPlayerGameInput_l:RTSPlayerGameInput = (RTSPlayerGameInput(Self.rtsPlayerLayerInterface_SelectedRTSLayersPlayerGameInput_t.getPlayerGameInput()))
            rtsPlayerGameInput_l.updatePaintable()
        End If
    End Method
    

    Method initInputProcessors()
        Self.inputProcessorArray[Canvas_S.jc().KEY_NUM1] = New SelectedRTSLayersPlayerUpgradeGameInputProcessor.jinit_SelectedRTSLayersPlayerUpgradeGameInputProcessor(Self)
        Self.inputProcessorArray[Canvas_S.jc().KEY_NUM3] = New SelectedRTSLayersPlayerDowngradeGameInputProcessor.jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor(Self)
        GameInputProcessorUtil_S.init(Self.inputProcessorArray)
    End Method
    

    Method processInputKey(key:Int)
        If Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput <> Null Then
            Self.inputProcessorArray[key].processEvent(AllBinaryGameLayerManager_S.getNullInstance(), GameKeyEvent_S.jc().NONE)
        End If
    End Method
    

    Method processInput(layerManager:AllBinaryLayerManager)
        Try
            Local size:Int = Self.list_SelectedRTSLayersPlayerGameInput_t.size()
            Local key:Int = 0
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < size
                Local gameKeyEvent_l:GameKeyEvent = GameKeyEvent(Self.list_SelectedRTSLayersPlayerGameInput_t.get(index))
                key = gameKeyEvent_l.getKey()
                Self.processInputKey(key)
                    index :+ 1
                Wend
            End If
            If Self.isSingleKeyProcessing Then
                Self.clear()
            Else
                Self.update()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.gameInputStrings_t.PROCESS_INPUT, e)
        End Try
    End Method
    

    Method getSelectedBasicArrayList:BasicArrayList()
        Return Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput
    End Method
    

    Method addSelectedRTSLayer(selectedLayer:RTSLayer)
        Self.paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = BasicArrayListUtil_S.getInstance().getImmutableInstance()
        If Object(selectedLayer) = Object(CollidableDestroyableDamageableLayer_S.getNullInstance()) Then
            Self.deselectAll()
            Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.clear()
        Else
            If (Not Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.contains(selectedLayer)) Then
                Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.add(selectedLayer)
            End If
        End If
        Self.paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput
    End Method
    

    Method setSelectedRTSLayer(selectedLayer:CollidableDestroyableDamageableLayer)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Selected Layer: ")
        If selectedLayer <> Null Then
            stringBuffer.append(selectedLayer.getName())
        End If
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "setSelectedRTSLayer")
        Self.paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = BasicArrayListUtil_S.getInstance().getImmutableInstance()
        Self.selectRTSLayerVisitorInterface_SelectedRTSLayersPlayerGameInput.visit(selectedLayer)
        Self.deselectAll()
        If Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() > 0 Then
            Self.getPreSelectedRTSLayersList().clear()
            Local tempList:BasicArrayList = Self.getPreSelectedRTSLayersList()
            Self.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput
            Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput = tempList
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Preselected: ").append(Self.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.toString()).toString(), Self, "setSelectedRTSLayer")
        End If
        If selectedLayer <> CollidableDestroyableDamageableLayer_S.getNullInstance() Then
            Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.add(selectedLayer)
        End If
        Self.paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput = Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput
    End Method
    

    Method getLastSelectedRtsLayer:CollidableDestroyableDamageableLayer()
        If Self.isAnyRTSLayerSelected() Then
            Return CollidableDestroyableDamageableLayer(Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.get(Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() - 1))
        Else
            Return CollidableDestroyableDamageableLayer_S.getNullInstance()
        End If
        Return Null
    End Method
    

    Method selectAllPreselected()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Select all Preselected: ")
        stringBuffer.append(Self.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.toString())
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selectAllPreselected")
        If 1 Then
            Local index:Int = Self.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() - 1
            #jl4
            While index >= 0
            Local rtsLayer_l:RTSLayer = RTSLayer(Self.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.get(index))
            rtsLayer_l.select_()
                index :- 1
            Wend
        End If
    End Method
    

    Method deselectAllPreselected()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Deselect all Preselected: ")
        stringBuffer.append(Self.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.toString())
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "deselectAllPreselected")
        If 1 Then
            Local index:Int = Self.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() - 1
            #jl5
            While index >= 0
            Local rtsLayer_l:RTSLayer = RTSLayer(Self.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.get(index))
            rtsLayer_l.deselect()
                index :- 1
            Wend
        End If
        Self.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput.clear()
    End Method
    

    Method deselectAll()
        If 1 Then
            Local index:Int = Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() - 1
            #jl6
            While index >= 0
            Local rtsLayer_l:RTSLayer = RTSLayer(Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.get(index))
            rtsLayer_l.deselect()
                index :- 1
            Wend
        End If
    End Method
    

    Method isAnyRTSLayerSelected:Int()
        If Self.selectedRTSLayersList_SelectedRTSLayersPlayerGameInput.size() = 0 Then
            Return False
        End If
        Return True
    End Method
    

    Method getPaintSelectedRTSLayersList:BasicArrayList()
        Return Self.paintSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput
    End Method
    

    Method getPreSelectedRTSLayersList:BasicArrayList()
        Return Self.preSelectedRTSLayersList_SelectedRTSLayersPlayerGameInput
    End Method
End Type

Type SelectedRTSLayersPlayerGameInput_S
    Global jinst:SelectedRTSLayersPlayerGameInput_S

    Function jc:SelectedRTSLayersPlayerGameInput_S()
        If jinst = Null Then
            jinst = New SelectedRTSLayersPlayerGameInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

