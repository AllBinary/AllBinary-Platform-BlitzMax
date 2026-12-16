' Generated Code Do Not Modify
' package org.allbinary.game.configuration.event
' juses GameFeatureListenerInterface LogUtil GameFeatureUtil BasicArrayListD BasicArrayList ForcedLogUtil CommonStrings AllBinaryEventObject StringMaker GameFeatureEvent Feature StringUtil Features

Type BaseChangedGameFeatureListener Extends JObject Implements GameFeatureListenerInterface
    Field logUtil_t:LogUtil
    Field gameFeatureUtil_t:GameFeatureUtil
    Field list_t:BasicArrayList
    Field changed_BaseChangedGameFeatureListener:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BaseChangedGameFeatureListener()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.gameFeatureUtil_t = GameFeatureUtil_S.getInstance()
        Self.list_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.changed_BaseChangedGameFeatureListener = True
    End Method

    Method jinit_BaseChangedGameFeatureListener:BaseChangedGameFeatureListener()
        Self.jfields_BaseChangedGameFeatureListener()
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(CommonStrings_S.getInstance().NOT_IMPLEMENTED, Self)
    End Method
    

    Method onGameFeatureChange(gameFeatureEvent_l:GameFeatureEvent)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.gameFeatureUtil_t.GAME_FEATURE_CHANGED).append(gameFeatureEvent_l.getWhatChanged()).toString(), Self, Self.gameFeatureUtil_t.ON_GAME_FEATURE_CHANGE)
        Self.list_t.add(gameFeatureEvent_l.getGameOption())
        Self.setChanged(True)
    End Method
    

    Method add(gameFeature:Feature)
        Self.list_t.add(gameFeature)
    End Method
    

    Method remove(gameFeature:Feature)
        Self.list_t.remove(gameFeature)
    End Method
    

    Method setChanged(initialized:Int)
        Self.changed_BaseChangedGameFeatureListener = initialized
        If (Not Self.isChanged()) Then
            Self.list_t.clear()
        End If
    End Method
    

    Method isChangedFeature:Int(gameFeature:Feature)
        Local isChanged:Int = Self.list_t.contains(gameFeature)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("GameFeature: ")
        stringBuffer.append(StringUtil_S.getInstance().toString(gameFeature))
        stringBuffer.append(" isFeature: ")
        stringBuffer.appendboolean(Features_S.getInstance().isFeature(gameFeature))
        stringBuffer.append(" isChanged: ")
        stringBuffer.appendboolean(isChanged)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "isChanged")
        Return isChanged
    End Method
    

    Method isChanged:Int()
        Return Self.changed_BaseChangedGameFeatureListener
    End Method
End Type

Type BaseChangedGameFeatureListener_S
    Global jinst:BaseChangedGameFeatureListener_S

    Function jc:BaseChangedGameFeatureListener_S()
        If jinst = Null Then
            jinst = New BaseChangedGameFeatureListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

