' Generated Code Do Not Modify
' package org.allbinary.android.input.motion.button
' juses Init ResourceUtil AndroidResources TouchButtonBlankResource TouchButtonGenericActionResource TouchButtonStartResource TouchButtonUpResource TouchButtonDownResource TouchButtonTurnLeftResource TouchButtonTurnRightResource TouchButtonStrafeLeftResource TouchButtonStrafeRightResource TouchButtonResource CommonButtons OperatingSystemFactory JInteger

Type TouchButtonAndroidResources Extends Init

    Method jinit_TouchButtonAndroidResources:TouchButtonAndroidResources()
        Self.jinit_Init()
        Return Self
    End Method
    

    Method init()
        Local resourceUtil_l:ResourceUtil = ResourceUtil_S.getInstance()
        Local androidResources_l:AndroidResources = AndroidResources_S.getInstance()
        Local RESOURCE_STRING_ARRAY_l:TouchButtonResource[] = [TouchButtonResource(TouchButtonBlankResource_S.getInstance()), TouchButtonResource(TouchButtonGenericActionResource_S.getInstance()), TouchButtonResource(TouchButtonStartResource_S.getInstance()), TouchButtonResource(TouchButtonUpResource_S.getInstance()), TouchButtonResource(TouchButtonDownResource_S.getInstance()), TouchButtonResource(TouchButtonTurnLeftResource_S.getInstance()), TouchButtonResource(TouchButtonTurnRightResource_S.getInstance()), TouchButtonResource(TouchButtonStrafeLeftResource_S.getInstance()), TouchButtonResource(TouchButtonStrafeRightResource_S.getInstance())]
        Local RESOURCE_ARRAY_l:Int[] = New Int[RESOURCE_STRING_ARRAY_l.Length]
        If CommonButtons_S.getInstance().STANDARD_BUTTON_SIZE = 128 Then
            RESOURCE_ARRAY_l[0] = androidResources_l.raw_t.touch_button_128_by_128
            RESOURCE_ARRAY_l[1] = androidResources_l.raw_t.touch_button_generic_action_128_by_128
            RESOURCE_ARRAY_l[2] = androidResources_l.raw_t.touch_button_start_128_by_128
            RESOURCE_ARRAY_l[3] = androidResources_l.raw_t.touch_button_up_arrow_128_by_128
            RESOURCE_ARRAY_l[4] = androidResources_l.raw_t.touch_button_down_arrow_128_by_128
            RESOURCE_ARRAY_l[5] = androidResources_l.raw_t.touch_button_turn_left_arrow_128_by_128
            RESOURCE_ARRAY_l[6] = androidResources_l.raw_t.touch_button_turn_right_arrow_128_by_128
            RESOURCE_ARRAY_l[7] = androidResources_l.raw_t.touch_button_strafe_left_arrow_128_by_128
            RESOURCE_ARRAY_l[8] = androidResources_l.raw_t.touch_button_strafe_right_arrow_128_by_128
            If OperatingSystemFactory_S.getInstance().getOperatingSystemInstance().isOverScan() Then
                resourceUtil_l.addResource(RESOURCE_STRING_ARRAY_l[2].HINT, JInteger_S.valueOf(androidResources_l.raw_t.ouya_o))
            End If
        Else
            RESOURCE_ARRAY_l[0] = androidResources_l.raw_t.touch_button_64_by_64
            RESOURCE_ARRAY_l[1] = androidResources_l.raw_t.touch_button_generic_action_64_by_64
            RESOURCE_ARRAY_l[2] = androidResources_l.raw_t.touch_button_start_64_by_64
            RESOURCE_ARRAY_l[3] = androidResources_l.raw_t.touch_button_up_arrow_64_by_64
            RESOURCE_ARRAY_l[4] = androidResources_l.raw_t.touch_button_down_arrow_64_by_64
            RESOURCE_ARRAY_l[5] = androidResources_l.raw_t.touch_button_turn_left_arrow_64_by_64
            RESOURCE_ARRAY_l[6] = androidResources_l.raw_t.touch_button_turn_right_arrow_64_by_64
            RESOURCE_ARRAY_l[7] = androidResources_l.raw_t.touch_button_strafe_left_arrow_64_by_64
            RESOURCE_ARRAY_l[8] = androidResources_l.raw_t.touch_button_strafe_right_arrow_64_by_64
        End If
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < RESOURCE_ARRAY_l.Length
            resourceUtil_l.addResource(RESOURCE_STRING_ARRAY_l[index].RESOURCE, JInteger_S.valueOf(RESOURCE_ARRAY_l[index]))
                index :+ 1
            Wend
        End If
    End Method
End Type

Type TouchButtonAndroidResources_S
    Global jinst:TouchButtonAndroidResources_S

    Function jc:TouchButtonAndroidResources_S()
        If jinst = Null Then
            jinst = New TouchButtonAndroidResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

