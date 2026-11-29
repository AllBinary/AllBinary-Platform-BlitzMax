' Generated Code Do Not Modify
' package org.allbinary.game.testgamedemo
' juses

Type R Extends JObject

    Method jinit_R:R()
        Return Self
    End Method
End Type

Type R_S
    Global jinst:R_S

    Function jc:R_S()
        If jinst = Null Then
            jinst = New R_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type R_attr Extends JObject

    Method jinit_R_attr:R_attr()
        Return Self
    End Method
End Type

Type R_attr_S
    Global jinst:R_attr_S

    Function jc:R_attr_S()
        If jinst = Null Then
            jinst = New R_attr_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type R_drawable Extends JObject

    Method jinit_R_drawable:R_drawable()
        Return Self
    End Method
End Type

Type R_drawable_S
    Global jinst:R_drawable_S

    Function jc:R_drawable_S()
        If jinst = Null Then
            jinst = New R_drawable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type R_id Extends JObject

    Method jinit_R_id:R_id()
        Return Self
    End Method
End Type

Type R_id_S
    Global jinst:R_id_S
    Field custom_web_view:Int
    Field ad_area_bottom:Int
    Field ad_area_left:Int
    Field ad_area_right:Int
    Field ad_area_top:Int

    Function jc:R_id_S()
        If jinst = Null Then
            jinst = New R_id_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
            Self.custom_web_view = $7f050000
            Self.ad_area_bottom = $7f060002
            Self.ad_area_left = $7f060003
            Self.ad_area_right = $7f060004
            Self.ad_area_top = $7f060001
    End Method
End Type

Type R_layout Extends JObject

    Method jinit_R_layout:R_layout()
        Return Self
    End Method
End Type

Type R_layout_S
    Global jinst:R_layout_S
    Field webview_layout:Int

    Function jc:R_layout_S()
        If jinst = Null Then
            jinst = New R_layout_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
            Self.webview_layout = $7f020000
    End Method
End Type

Type R_raw Extends JObject

    Method jinit_R_raw:R_raw()
        Return Self
    End Method
End Type

Type R_raw_S
    Global jinst:R_raw_S
    Field about:Int
    Field privacy_policy:Int
    Field error:Int
    Field licenseinitdata:Int
    Field partner:Int
    Field select_:Int
    Field test:Int
    Field testgamedemo_wait_256_by_256:Int
    Field touch_button_128_by_128:Int
    Field touch_button_64_by_64:Int
    Field touch_button_down_arrow_128_by_128:Int
    Field touch_button_down_arrow_64_by_64:Int
    Field touch_button_generic_action_128_by_128:Int
    Field touch_button_generic_action_64_by_64:Int
    Field touch_button_start_128_by_128:Int
    Field touch_button_start_64_by_64:Int
    Field touch_button_strafe_left_arrow_128_by_128:Int
    Field touch_button_strafe_left_arrow_64_by_64:Int
    Field touch_button_strafe_right_arrow_128_by_128:Int
    Field touch_button_strafe_right_arrow_64_by_64:Int
    Field touch_button_turn_left_arrow_128_by_128:Int
    Field touch_button_turn_left_arrow_64_by_64:Int
    Field touch_button_turn_right_arrow_128_by_128:Int
    Field touch_button_turn_right_arrow_64_by_64:Int
    Field touch_button_up_arrow_128_by_128:Int
    Field touch_button_up_arrow_64_by_64:Int
    Field ouya_a:Int
    Field ouya_o:Int
    Field ouya_u:Int
    Field ouya_y:Int
    Field ouya_key:Int
    Field google_key:Int

    Function jc:R_raw_S()
        If jinst = Null Then
            jinst = New R_raw_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
            Self.about = $7f030000
            Self.privacy_policy = $7f030001
            Self.error = $7f040000
            Self.licenseinitdata = $7f040001
            Self.partner = $7f040002
            Self.select_ = $7f040003
            Self.test = $7f040004
            Self.testgamedemo_wait_256_by_256 = $7f040005
            Self.touch_button_128_by_128 = $7f040026
            Self.touch_button_64_by_64 = $7f040027
            Self.touch_button_down_arrow_128_by_128 = $7f04002a
            Self.touch_button_down_arrow_64_by_64 = $7f04002b
            Self.touch_button_generic_action_128_by_128 = $7f04002c
            Self.touch_button_generic_action_64_by_64 = $7f04002d
            Self.touch_button_start_128_by_128 = $7f040038
            Self.touch_button_start_64_by_64 = $7f040039
            Self.touch_button_strafe_left_arrow_128_by_128 = $7f04003a
            Self.touch_button_strafe_left_arrow_64_by_64 = $7f04003b
            Self.touch_button_strafe_right_arrow_128_by_128 = $7f04003c
            Self.touch_button_strafe_right_arrow_64_by_64 = $7f04003d
            Self.touch_button_turn_left_arrow_128_by_128 = $7f04003e
            Self.touch_button_turn_left_arrow_64_by_64 = $7f04003f
            Self.touch_button_turn_right_arrow_128_by_128 = $7f040040
            Self.touch_button_turn_right_arrow_64_by_64 = $7f040041
            Self.touch_button_up_arrow_128_by_128 = $7f040042
            Self.touch_button_up_arrow_64_by_64 = $7f040043
            Self.ouya_a = $7f040012
            Self.ouya_o = $7f040014
            Self.ouya_u = $7f040015
            Self.ouya_y = $7f040016
            Self.ouya_key = $7f040013
            Self.google_key = $7f040013
    End Method
End Type

Type R_string Extends JObject

    Method jinit_R_string:R_string()
        Return Self
    End Method
End Type

Type R_string_S
    Global jinst:R_string_S
    Field progressbar_in_title_string:Int

    Function jc:R_string_S()
        If jinst = Null Then
            jinst = New R_string_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
            Self.progressbar_in_title_string = $7f050001
    End Method
End Type

