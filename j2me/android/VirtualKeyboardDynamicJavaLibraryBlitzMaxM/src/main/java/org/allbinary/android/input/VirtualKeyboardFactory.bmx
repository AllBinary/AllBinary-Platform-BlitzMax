' Generated Code Do Not Modify
' package org.allbinary.android.input
' juses VirtualKeyboard AndroidInfoFactory VirtualKeyboardAPI3 VirtualKeyboardAPI1 Activity

Type VirtualKeyboardFactory Extends JObject

    Method jinit_VirtualKeyboardFactory:VirtualKeyboardFactory()
        Return Self
    End Method
End Type

Type VirtualKeyboardFactory_S
    Global jinst:VirtualKeyboardFactory_S
    Field virtualKeyboard_t:VirtualKeyboard

    Function jc:VirtualKeyboardFactory_S()
        If jinst = Null Then
            jinst = New VirtualKeyboardFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.virtualKeyboard_t = VirtualKeyboard_S.jc().NULL_VIRTUAL_KEYBOARD
    End Method
    

    Function init(activity_l:Activity)
        Local SDK_VERSION:Int = AndroidInfoFactory_S.getInstance().getVersion()
        If SDK_VERSION <= 2 Then
            VirtualKeyboardFactory_S.jc().virtualKeyboard_t = New VirtualKeyboardAPI1.jinit_VirtualKeyboardAPI1(activity_l)
        Else
            VirtualKeyboardFactory_S.jc().virtualKeyboard_t = New VirtualKeyboardAPI3.jinit_VirtualKeyboardAPI3(activity_l)
        End If
    End Function
    

    Function getInstance:VirtualKeyboard()
        Return VirtualKeyboardFactory_S.jc().virtualKeyboard_t
    End Function
End Type

