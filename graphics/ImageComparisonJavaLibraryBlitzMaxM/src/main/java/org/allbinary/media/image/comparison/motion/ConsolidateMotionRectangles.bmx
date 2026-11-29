' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses MotionRectangles LogUtil BasicArrayList MotionRectangle Exception BasicArrayListD Rectangle

Type ConsolidateMotionRectangles Extends MotionRectangles
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ConsolidateMotionRectangles()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ConsolidateMotionRectangles:ConsolidateMotionRectangles(motionRectangles_l:MotionRectangles)
        Self.jinit_MotionRectangles(ConsolidateMotionRectangles_S.jc().NAME, motionRectangles_l.getImageComparisonResult())
        Self.jfields_ConsolidateMotionRectangles()
        Local vector:BasicArrayList = motionRectangles_l.getVector()
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local motionRectangle_l:MotionRectangle = MotionRectangle(vector.get(index))
            vector.add(motionRectangle_l.clone())
                index :+ 1
            Wend
        End If
        Self.consolidateMotionRectangles()
        Return Self
    End Method
    

    Method consolidateMotionRectangles()
        Local vector:BasicArrayList = Self.getVector()
        Self.logUtil_t.putF("Start - Size Before: " + String(vector.size()), Self, "consolidateMotionRectangleConstraints")
        Local removeVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local motionRectangle_l:MotionRectangle = MotionRectangle(vector.get(index))
            If 1 Then
                Local i:Int = index + 1
                #jl3
                While i < vector.size()
                Local motionRectangle2:MotionRectangle = MotionRectangle(vector.get(i))
                Local rectangle_l:Rectangle = motionRectangle_l.getRectangle()
                Local rectangle2:Rectangle = motionRectangle2.getRectangle()
                Local x2:Int = rectangle_l.x + rectangle_l.width
                Local y2:Int = rectangle_l.y + rectangle_l.height
                Local rightX:Int = rectangle2.x + rectangle2.width
                Local bottomY:Int = rectangle2.y + rectangle2.height
                If (((rectangle_l.x <= rectangle2.x) And (rectangle_l.y <= rectangle2.y)) And (x2 >= rightX)) And (y2 >= bottomY) Then
                    removeVector.add(motionRectangle2)
                End If
                    i :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
        Self.remove(removeVector)
    End Method
    

    Method remove(removeVector:BasicArrayList)
        Local vector:BasicArrayList = Self.getVector()
        Local size:Int = removeVector.size()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            vector.remove(removeVector.get(index))
                index :+ 1
            Wend
        End If
    End Method
End Type

Type ConsolidateMotionRectangles_S
    Global jinst:ConsolidateMotionRectangles_S
    Field NAME:String

    Function jc:ConsolidateMotionRectangles_S()
        If jinst = Null Then
            jinst = New ConsolidateMotionRectangles_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "consolidatedMotionRectangles_"
    End Method
End Type

