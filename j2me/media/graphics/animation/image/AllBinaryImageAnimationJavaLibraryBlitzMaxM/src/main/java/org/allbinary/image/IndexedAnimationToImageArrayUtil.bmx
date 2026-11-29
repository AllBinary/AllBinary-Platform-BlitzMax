' Generated Code Do Not Modify
' package org.allbinary.image
' juses Image AnimationFrameToImageUtil IndexedAnimation Exception

Type IndexedAnimationToImageArrayUtil Extends JObject

    Method jinit_IndexedAnimationToImageArrayUtil:IndexedAnimationToImageArrayUtil()
        Return Self
    End Method
End Type

Type IndexedAnimationToImageArrayUtil_S
    Global jinst:IndexedAnimationToImageArrayUtil_S

    Function jc:IndexedAnimationToImageArrayUtil_S()
        If jinst = Null Then
            jinst = New IndexedAnimationToImageArrayUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:Image[](width:Int, height:Int, sequentialAnimationInterface:IndexedAnimation)
        Local size:Int = sequentialAnimationInterface.getAnimationSize()
        Local imageArray:Image[] = New Image[size]
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            sequentialAnimationInterface.setFrame(index)
            imageArray[index] = AnimationFrameToImageUtil_S.getInstance().getInstanceWH(width, height, sequentialAnimationInterface)
                index :+ 1
            Wend
        End If
        Return imageArray
    End Function
End Type

