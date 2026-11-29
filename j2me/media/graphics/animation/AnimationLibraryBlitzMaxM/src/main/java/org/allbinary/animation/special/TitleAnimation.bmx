' Generated Code Do Not Modify
' package org.allbinary.animation.special
' juses SpecialAnimation ABSystemWrapper BasicColor IndexedAnimation DisplayInfoSingleton IndexedAnimationBehavior AnimationBehavior PrimitiveIntUtil Graphics BasicColorFactory JInteger

Type TitleAnimation Extends SpecialAnimation
    Field systemWrapper:ABSystemWrapper
    Field deltaX:Float
    Field deltaY:Float
    Field deltaZ:Float
    Field basicColorArray:BasicColor[]
    Field dxArray:Int[]
    Field dyArray:Int[]
    Field widthP:Int
    Field animationInterfaceArray:IndexedAnimation[]
    Field sizeP:Int
    Field y:Int
    Field lastFrameStartTime_TitleAnimation:Long
    Field displayInfoSingleton_TitleAnimation_t:DisplayInfoSingleton
    Field CLEAR_COLOR:BasicColor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TitleAnimation()
        Self.systemWrapper = ABSystemWrapper_S.getInstance()
        Self.displayInfoSingleton_TitleAnimation_t = DisplayInfoSingleton_S.getInstance()
        Self.CLEAR_COLOR = BasicColorFactory_S.getInstance().CLEAR_COLOR
    End Method
    

    Method jinit_TitleAnimation:TitleAnimation(animationInterfaceArray:IndexedAnimation[], basicColorArray:BasicColor[], dxArray:Int[], dyArray:Int[], y:Int, width:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_SpecialAnimation(animationBehavior_l)
        Self.jfields_TitleAnimation()
        Self.lastFrameStartTime_TitleAnimation = Self.systemWrapper.currentTimeMillis()
        Self.animationInterfaceArray = animationInterfaceArray
        Self.sizeP = Self.animationInterfaceArray.Length
        Self.basicColorArray = basicColorArray
        Self.dxArray = dxArray
        Self.dyArray = dyArray
        Self.y = y
        Self.widthP = width
        Self.reset()
        Return Self
    End Method
    

    Method nextFrame()
        Local currentTime:Long = Self.systemWrapper.currentTimeMillis()
        Local totalTimeElapsed:Long = currentTime - Self.lastFrameStartTime_TitleAnimation
        Local indexedAnimationBehavior_l:IndexedAnimationBehavior = IndexedAnimationBehavior(Self.getAnimationBehavior())
        If totalTimeElapsed > indexedAnimationBehavior_l.frameDelayTime Then
            Self.previousFrame()
            Self.lastFrameStartTime_TitleAnimation = currentTime
        End If
        If Self.animationInterfaceArray[0].getFrame() = 0 Then
            indexedAnimationBehavior_l.loopIndex :+ 1
        End If
    End Method
    

    Method isComplete:Int()
        Local indexedAnimationBehavior_l:IndexedAnimationBehavior = IndexedAnimationBehavior(Self.getAnimationBehavior())
        If ((indexedAnimationBehavior_l.loopTotal = -1) Or (indexedAnimationBehavior_l.loopIndex < indexedAnimationBehavior_l.loopTotal)) Or (Self.getFrame() <> 0) Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method getSize:Int()
        Return Self.animationInterfaceArray[0].getSize()
    End Method
    

    Method getFrame:Int()
        Return Self.animationInterfaceArray[0].getFrame()
    End Method
    

    Method setFrame(frame:Int)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < Self.sizeP
            Self.animationInterfaceArray[index].setFrame(frame)
                index :+ 1
            Wend
        End If
    End Method
    

    Method setLastFrame()
        Self.setFrame(Self.getSize() - 1)
    End Method
    

    Method reset()
        Self.setLastFrame()
        Local indexedAnimationBehavior_l:IndexedAnimationBehavior = (IndexedAnimationBehavior(Self.getAnimationBehavior()))
        indexedAnimationBehavior_l.reset()
    End Method
    

    Method previousFrame()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < Self.sizeP
            Self.animationInterfaceArray[index].previousFrame()
                index :+ 1
            Wend
        End If
    End Method
    

    Method paintFrameXY(graphics_l:Graphics, frame:Int, x:Int, y:Int)
        Self.setFrame(frame)
        Self.paintXY(graphics_l, x, y)
    End Method
    

    Method paintXY(graphics_l:Graphics, ax:Int, ay:Int)
        Local x:Int = 0
        If Self.widthP <> JInteger_S.jc().MIN_VALUE Then
            x = ((Self.displayInfoSingleton_TitleAnimation_t.getLastWidth() - Self.widthP) / 2)
        End If
        Local deltaX:Int = 0
        Local deltaY:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < Self.sizeP
            deltaX = Self.dxArray[index] + x
            deltaY = Self.dyArray[index] + Self.y
            If Self.basicColorArray[index] <> Self.CLEAR_COLOR Then
                Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.basicColorArray[index])
            End If
            Self.animationInterfaceArray[index].paintXY(graphics_l, deltaX, deltaY)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type TitleAnimation_S
    Global jinst:TitleAnimation_S

    Function jc:TitleAnimation_S()
        If jinst = Null Then
            jinst = New TitleAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createAnimation:TitleAnimation(animationInterfaceArray:IndexedAnimation[], basicColorArray:BasicColor[], dxArray:Int[], dyArray:Int[], y:Int, width:Int)
        Return New TitleAnimation.jinit_TitleAnimation(animationInterfaceArray, basicColorArray, dxArray, dyArray, y, width, New IndexedAnimationBehavior.jinit_IndexedAnimationBehavior(1, 250))
    End Function
End Type

