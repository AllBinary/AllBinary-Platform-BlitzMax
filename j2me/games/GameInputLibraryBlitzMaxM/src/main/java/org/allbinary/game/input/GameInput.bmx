' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses LogUtil CommonStrings BasicArrayList Features InputFeatureFactory GameKeyEvent

Type GameInput Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field gameKeyEventList_GameInput:BasicArrayList
    Field removalGameKeyEventList_GameInput:BasicArrayList
    Field isRemoveDuplicateKeyPresses:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameInput()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_GameInput:GameInput(gameKeyEventList:BasicArrayList, removalGameKeyEventList:BasicArrayList)
        Self.jfields_GameInput()
        Self.gameKeyEventList_GameInput = gameKeyEventList
        Self.removalGameKeyEventList_GameInput = removalGameKeyEventList
        Self.isRemoveDuplicateKeyPresses = Features_S.getInstance().isFeature(InputFeatureFactory_S.getInstance().REMOVE_DUPLICATE_KEY_PRESSES)
        Return Self
    End Method
    

    Method add(gameKeyEvent_l:GameKeyEvent)
        If Self.isRemoveDuplicateKeyPresses And Self.gameKeyEventList_GameInput.contains(gameKeyEvent_l) Then
            Return
        End If
        If gameKeyEvent_l <> Null Then
            Self.gameKeyEventList_GameInput.add(gameKeyEvent_l)
        Else
            Self.logUtil_t.putF("Danger Passed Null GameKeyEvent", Self, Self.commonStrings_t.ADD)
        End If
    End Method
    

    Method addForRemoval(gameKeyEvent_l:GameKeyEvent)
        Self.removalGameKeyEventList_GameInput.add(gameKeyEvent_l)
    End Method
    

    Method isForRemoval:Int(gameKeyEvent_l:GameKeyEvent)
        Return Self.removalGameKeyEventList_GameInput.contains(gameKeyEvent_l)
    End Method
    

    Method clear()
        Self.gameKeyEventList_GameInput.clear()
    End Method
    

    Method removeNonAIInputGameKeyEvents()
        Local list:BasicArrayList = Self.gameKeyEventList_GameInput
        Local gameKeyEvent_l:GameKeyEvent
        If 1 Then
            Local index:Int = list.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            gameKeyEvent_l = GameKeyEvent(list.objectArray[index])
            If gameKeyEvent_l.getSourceId() <> 1 Then
                list.removeAt(index)
            End If
            Wend
        End If
    End Method
    

    Method update()
        Local removeList:BasicArrayList = Self.removalGameKeyEventList_GameInput
        Local list:BasicArrayList = Self.gameKeyEventList_GameInput
        Local size:Int = removeList.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local anyType:Object = removeList.objectArray[index]
            If 1 Then
                Local index2:Int = list.size()
                #jl3
                While JR.preAddI(index2, -1) >= 0
                If list.objectArray[index2] = anyType Then
                    list.removeAt(index2)
                End If
                Wend
            End If
                index :+ 1
            Wend
        End If
        removeList.clear()
    End Method
    

    Method getRemovalGameKeyEventList:BasicArrayList()
        Return Self.removalGameKeyEventList_GameInput
    End Method
    

    Method getGameKeyEventList:BasicArrayList()
        Return Self.gameKeyEventList_GameInput
    End Method
End Type

Type GameInput_S
    Global jinst:GameInput_S

    Function jc:GameInput_S()
        If jinst = Null Then
            jinst = New GameInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

