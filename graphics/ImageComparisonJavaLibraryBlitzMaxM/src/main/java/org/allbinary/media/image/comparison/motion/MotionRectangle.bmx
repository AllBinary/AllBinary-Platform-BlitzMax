' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses Cloneable Rectangle BasicArrayList BasicArrayListD

Type MotionRectangle Extends JObject Implements Cloneable
    Field rectangle_MotionRectangle_t:Rectangle
    Field pixelDeltaVector_MotionRectangle:BasicArrayList
    

    Method jinit_MotionRectangle:MotionRectangle(rectangle_l:Rectangle)
        Self.setRectangle(rectangle_l)
        Self.setPixelDeltaVector(New BasicArrayListD.jinit_BasicArrayListD())
        Return Self
    End Method
    

    Method getRectangle:Rectangle()
        Return Self.rectangle_MotionRectangle_t
    End Method
    

    Method setRectangle(rectangle_l:Rectangle)
        Self.rectangle_MotionRectangle_t = rectangle_l
    End Method
    

    Method getPixelDeltaVector:BasicArrayList()
        Return Self.pixelDeltaVector_MotionRectangle
    End Method
    

    Method setPixelDeltaVector(pixelDeltaVector:BasicArrayList)
        Self.pixelDeltaVector_MotionRectangle = pixelDeltaVector
    End Method
    

    Method clone:Object()
        Local motionRectangle_l:MotionRectangle = New MotionRectangle.jinit_MotionRectangle(jcast_MotionRectangle_rectangle(Self.getRectangle().clone()))
        motionRectangle_l.setPixelDeltaVector(BasicArrayList(Self.getPixelDeltaVector().clone()))
        Return motionRectangle_l
    End Method
End Type

Type MotionRectangle_S
    Global jinst:MotionRectangle_S

    Function jc:MotionRectangle_S()
        If jinst = Null Then
            jinst = New MotionRectangle_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_MotionRectangle_rectangle:Rectangle(o:Object)
    Return Rectangle(o)
End Function

