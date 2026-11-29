' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses GameInput GameKeyEventListenerInterface GameInputStrings BasicArrayList GameKeyEvent PreLogUtil StringMaker CommonLabels JInteger ForcedLogUtil EventStrings AllBinaryEventObject

Type PlayerGameInput Extends GameInput Implements GameKeyEventListenerInterface
    Field gameInputStrings_t:GameInputStrings
    Field playerInputId_PlayerGameInput:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlayerGameInput()
        Self.gameInputStrings_t = GameInputStrings_S.getInstance()
    End Method
    

    Method jinit_PlayerGameInput:PlayerGameInput(gameKeyEventList:BasicArrayList, removalGameKeyEventList:BasicArrayList, playerInputId:Int)
        Self.jinit_GameInput(gameKeyEventList, removalGameKeyEventList)
        Self.jfields_PlayerGameInput()
        Self.playerInputId_PlayerGameInput = playerInputId
        Return Self
    End Method
    

    Method onPressGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
        Self.add(gameKeyEvent_l)
        Self.addForRemoval(gameKeyEvent_l)
    End Method
    

    Method onDownGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
        Self.add(gameKeyEvent_l)
    End Method
    

    Method onDownKeyEvent(gameKeyEvent_l:GameKeyEvent)
        Self.add(gameKeyEvent_l)
        Self.addForRemoval(gameKeyEvent_l)
    End Method
    

    Method onDownKey(gameKeyEvent_l:JInteger)
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().START_LABEL).append(gameKeyEvent_l.toString()).toString(), Self, Self.gameInputStrings_t.ON_DOWN_GAME_KEY)
    End Method
    

    Method onUpGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
        Self.addForRemoval(gameKeyEvent_l)
    End Method
    

    Method onUpKeyEvent(gameKeyEvent_l:JInteger)
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method getPlayerInputId:Int()
        Return Self.playerInputId_PlayerGameInput
    End Method
End Type

Type PlayerGameInput_S
    Global jinst:PlayerGameInput_S

    Function jc:PlayerGameInput_S()
        If jinst = Null Then
            jinst = New PlayerGameInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

