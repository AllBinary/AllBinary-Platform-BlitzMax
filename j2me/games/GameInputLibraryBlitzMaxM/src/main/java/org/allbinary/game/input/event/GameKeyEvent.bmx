' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses AllBinaryEventObject NullUtil StringMaker

Type GameKeyEvent Extends AllBinaryEventObject
    Field sourceId_GameKeyEvent:Int
    Field repeated_GameKeyEvent:Int
    Field key_GameKeyEvent_t:Int
    Field gameActionKey_GameKeyEvent:Int
    Field originalKey_GameKeyEvent:Int
    

    Method jinit_GameKeyEvent:GameKeyEvent(anyType:Object, sourceId:Int, originalKey:Int, gameActionKey:Int, key:Int, repeated:Int)
        Self.jinit_AllBinaryEventObject(anyType)
        Self.sourceId_GameKeyEvent = sourceId
        Self.setOriginalKey(originalKey)
        Self.key_GameKeyEvent_t = key
        Self.setGameActionKey(gameActionKey)
        Self.setRepeatEvents(repeated)
        Return Self
    End Method
    

    Method init(anyType:Object)
        Self.setSource(anyType)
    End Method
    

    Method setRepeatEvents(repeated:Int)
        Self.repeated_GameKeyEvent = repeated
    End Method
    

    Method hasRepeatEvents:Int()
        Return Self.repeated_GameKeyEvent
    End Method
    

    Method getKey:Int()
        Return Self.key_GameKeyEvent_t
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("~nKey: ")
        stringBuffer.appendint(Self.getKey())
        Return stringBuffer.toString()
    End Method
    

    Method getOriginalKey:Int()
        Return Self.originalKey_GameKeyEvent
    End Method
    

    Method setOriginalKey(originalKey:Int)
        Self.originalKey_GameKeyEvent = originalKey
    End Method
    

    Method getGameActionKey:Int()
        Return Self.gameActionKey_GameKeyEvent
    End Method
    

    Method setGameActionKey(gameActionKey:Int)
        Self.gameActionKey_GameKeyEvent = gameActionKey
    End Method
    

    Method getSourceId:Int()
        Return Self.sourceId_GameKeyEvent
    End Method
End Type

Type GameKeyEvent_S
    Global jinst:GameKeyEvent_S
    Field NONE:GameKeyEvent

    Function jc:GameKeyEvent_S()
        If jinst = Null Then
            jinst = New GameKeyEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NONE = New GameKeyEvent.jinit_GameKeyEvent(NullUtil_S.getInstance().NULL_OBJECT, -1, -1, -1, -1, False)
    End Method
    

    Function createEvent:GameKeyEvent(anyType:Object, sourceId:Int, key:Int)
        Return New GameKeyEvent.jinit_GameKeyEvent(anyType, sourceId, 0, 0, key, False)
    End Function
End Type

