' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses KeyEvent Canvas

Type AndroidNumberKeyToJ2MECanvasNumberKey Extends JObject
    

    Method jinit_AndroidNumberKeyToJ2MECanvasNumberKey:AndroidNumberKeyToJ2MECanvasNumberKey()
        Return Self
    End Method
End Type

Type AndroidNumberKeyToJ2MECanvasNumberKey_S
    Global jinst:AndroidNumberKeyToJ2MECanvasNumberKey_S
    Field androidtoJavaMicroEditionKeyMap:Int[]

    Function jc:AndroidNumberKeyToJ2MECanvasNumberKey_S()
        If jinst = Null Then
            jinst = New AndroidNumberKeyToJ2MECanvasNumberKey_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.androidtoJavaMicroEditionKeyMap = New Int[17]
    End Method
    

    Function init()
        AndroidNumberKeyToJ2MECanvasNumberKey_S.jc().androidtoJavaMicroEditionKeyMap[KeyEvent_S.jc().KEYCODE_0] = Canvas_S.jc().KEY_NUM0
        AndroidNumberKeyToJ2MECanvasNumberKey_S.jc().androidtoJavaMicroEditionKeyMap[KeyEvent_S.jc().KEYCODE_1] = Canvas_S.jc().KEY_NUM1
        AndroidNumberKeyToJ2MECanvasNumberKey_S.jc().androidtoJavaMicroEditionKeyMap[KeyEvent_S.jc().KEYCODE_2] = Canvas_S.jc().KEY_NUM2
        AndroidNumberKeyToJ2MECanvasNumberKey_S.jc().androidtoJavaMicroEditionKeyMap[KeyEvent_S.jc().KEYCODE_3] = Canvas_S.jc().KEY_NUM3
        AndroidNumberKeyToJ2MECanvasNumberKey_S.jc().androidtoJavaMicroEditionKeyMap[KeyEvent_S.jc().KEYCODE_4] = Canvas_S.jc().KEY_NUM4
        AndroidNumberKeyToJ2MECanvasNumberKey_S.jc().androidtoJavaMicroEditionKeyMap[KeyEvent_S.jc().KEYCODE_5] = Canvas_S.jc().KEY_NUM5
        AndroidNumberKeyToJ2MECanvasNumberKey_S.jc().androidtoJavaMicroEditionKeyMap[KeyEvent_S.jc().KEYCODE_6] = Canvas_S.jc().KEY_NUM6
        AndroidNumberKeyToJ2MECanvasNumberKey_S.jc().androidtoJavaMicroEditionKeyMap[KeyEvent_S.jc().KEYCODE_7] = Canvas_S.jc().KEY_NUM7
        AndroidNumberKeyToJ2MECanvasNumberKey_S.jc().androidtoJavaMicroEditionKeyMap[KeyEvent_S.jc().KEYCODE_8] = Canvas_S.jc().KEY_NUM8
        AndroidNumberKeyToJ2MECanvasNumberKey_S.jc().androidtoJavaMicroEditionKeyMap[KeyEvent_S.jc().KEYCODE_9] = Canvas_S.jc().KEY_NUM9
    End Function
    

    Function getKey:Int(key:Int)
        If key < AndroidNumberKeyToJ2MECanvasNumberKey_S.jc().androidtoJavaMicroEditionKeyMap.Length Then
            Local value:Int = AndroidNumberKeyToJ2MECanvasNumberKey_S.jc().androidtoJavaMicroEditionKeyMap[key]
            If value <> 0 Then
                Return value
            End If
        End If
        Return key
    End Function
End Type

