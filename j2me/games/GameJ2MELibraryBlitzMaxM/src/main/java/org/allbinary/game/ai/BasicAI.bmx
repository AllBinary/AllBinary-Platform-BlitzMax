' Generated Code Do Not Modify
' package org.allbinary.game.ai
' juses ArtificialIntelligence GameKeyEventSourceInterface SmallIntegerSingletonFactory JInteger LogUtil CommonStrings GameKeyEventFactory AllBinaryLayer GameInput Exception AllBinaryLayerManager StringMaker CommonSeps CanvasUtil

Type BasicAI Extends ArtificialIntelligence Implements GameKeyEventSourceInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field gameKeyEventFactory_t:GameKeyEventFactory
    Field ownerLayerInterface_BasicAI:AllBinaryLayer
    Field gameInput_BasicAI_t:GameInput
    Field lastKey_BasicAI:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicAI()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.gameKeyEventFactory_t = GameKeyEventFactory_S.getInstance()
        Self.lastKey_BasicAI = -1
    End Method
    

    Method jinit_BasicAI:BasicAI(ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_ArtificialIntelligence()
        Self.jfields_BasicAI()
        Self.ownerLayerInterface_BasicAI = ownerLayerInterface
        Self.gameInput_BasicAI_t = gameInput_l
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method processKeyAI(key:Int)
        If key <> -1 Then
            Self.gameInput_BasicAI_t.add(Self.gameKeyEventFactory_t.getInstanceForKey(Self, key))
        End If
    End Method
    

    Method setLastKey(lastKey:Int)
        Self.lastKey_BasicAI = lastKey
    End Method
    

    Method getLastKey:Int()
        Return Self.lastKey_BasicAI
    End Method
    

    Method getOwnerLayerInterface:AllBinaryLayer()
        Return Self.ownerLayerInterface_BasicAI
    End Method
    

    Method getGameInput:GameInput()
        Return Self.gameInput_BasicAI_t
    End Method
    

    Method getName:String()
        Return JR.className(Self)
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(CommonSeps_S.getInstance().NEW_LINE)
        stringBuffer.append(Self.getName())
        stringBuffer.append(" LastKey: ")
        stringBuffer.append(CanvasUtil_S.getKeyName(Self.getLastKey()))
        Return stringBuffer.toString()
    End Method
    

    Method getSourceId:Int()
        Return 1
    End Method
End Type

Type BasicAI_S
    Global jinst:BasicAI_S
    Field AI_VISITOR:JInteger
    Field ID:JInteger

    Function jc:BasicAI_S()
        If jinst = Null Then
            jinst = New BasicAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.AI_VISITOR = SmallIntegerSingletonFactory_S.getInstance().getAt(2)
        Self.ID = SmallIntegerSingletonFactory_S.getInstance().getAt(1)
    End Method
End Type

