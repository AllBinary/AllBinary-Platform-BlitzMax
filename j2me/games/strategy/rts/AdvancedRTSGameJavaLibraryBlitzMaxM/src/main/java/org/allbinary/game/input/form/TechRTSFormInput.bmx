' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses RTSFormInput AllBinaryEventObject GameNotificationEvent BasicColorFactory RTSGameStrings SmallIntegerSingletonFactory BooleanFactory Group GeographicMapCompositeInterface BasicGeographicMap AllBinaryGameLayerManager Exception CommonStrings StringMaker TechnologyRTSInterfaceImageItem RTSInterface Capital ErrorSound GameNotificationEventHandler BuildingSound TechEventHandler CollidableDestroyableDamageableLayer RTSPlayerLayerInterface AllBinaryLayerManager ABCustomItem

Type TechRTSFormInput Extends RTSFormInput
    Field EVENT_TechRTSFormInput:AllBinaryEventObject
    Field noMoneyGameNotificationEvent:GameNotificationEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TechRTSFormInput()
        Self.EVENT_TechRTSFormInput = New AllBinaryEventObject.jinit_AllBinaryEventObject(Self)
    End Method
    

    Method jinit_TechRTSFormInput:TechRTSFormInput(groupInterface:Group[])
        Self.jinit_RTSFormInput(groupInterface)
        Self.jfields_TechRTSFormInput()
        Local basicColorFactory_l:BasicColorFactory = BasicColorFactory_S.getInstance()
        Local jhaN82505:String = RTSGameStrings_S.getInstance().NO_MONEY; Local jhaN82529:JInteger = SmallIntegerSingletonFactory_S.getInstance().getAt(2); Self.noMoneyGameNotificationEvent = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN82505, jhaN82529, basicColorFactory_l.WHITE, BooleanFactory_S.getInstance().FALSE_)
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Super.setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(allBinaryGameLayerManager_l)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Self.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    End Method
    

    Method processGameSpecific(associatedRtsLayer:CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, item:ABCustomItem, itemIndex:Int)
        Super.process(layerManager)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        Local technologyRTSInterfaceImageItem_l:TechnologyRTSInterfaceImageItem = TechnologyRTSInterfaceImageItem(item)
        Local rtsInterface_l:RTSInterface = technologyRTSInterfaceImageItem_l.getRtsInterface()
        Self.logUtil_t.putF(stringMaker_l.append("isUpgradeable: ").appendboolean(rtsInterface_l.isUpgradeable()).toString(), Self, commonStrings_l.PROCESS_t)
        If rtsInterface_l.isUpgradeable() Then
            Local cost:Int = rtsInterface_l.getUpgradeCost()
            Local capital_l:Capital = rtsPlayerLayerInterface_l.getCapital()
            stringMaker_l.delete_(0, stringMaker_l.length())
            Self.logUtil_t.putF(stringMaker_l.appendint(cost).append("<=").appendint(capital_l.getTotalMoney()).toString(), Self, commonStrings_l.PROCESS_t)
            If cost <= capital_l.getTotalMoney() Then
                rtsPlayerLayerInterface_l.add(BuildingSound_S.getInstance())
                capital_l.removeMoney(cost)
                rtsInterface_l.upgrade()
                technologyRTSInterfaceImageItem_l.update()
                TechEventHandler_S.getInstance().fireEvent(Self.EVENT_TechRTSFormInput)
            Else
                rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
                If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                    GameNotificationEventHandler_S.getInstance().fireEvent(Self.noMoneyGameNotificationEvent)
                End If
            End If
        End If
    End Method
End Type

Type TechRTSFormInput_S
    Global jinst:TechRTSFormInput_S

    Function jc:TechRTSFormInput_S()
        If jinst = Null Then
            jinst = New TechRTSFormInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

