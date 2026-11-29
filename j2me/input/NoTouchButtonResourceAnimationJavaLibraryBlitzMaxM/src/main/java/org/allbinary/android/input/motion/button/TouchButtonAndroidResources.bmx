' Generated Code Do Not Modify
' package org.allbinary.android.input.motion.button
' juses Init

Type TouchButtonAndroidResources Extends Init

    Method jinit_TouchButtonAndroidResources:TouchButtonAndroidResources()
        Self.jinit_Init()
        Return Self
    End Method
    

    Method init()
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

