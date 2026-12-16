' Generated Code Do Not Modify
' package org.allbinary.game.combat.damage
' juses DamageFloaters LogUtil AllBinaryLayer IndexedAnimation CircularIndexUtil ViewPositionBase CommonStrings CanvasStrings Exception Graphics

Type AnimationDamageFloaters Extends DamageFloaters
    Field logUtil_t:LogUtil
    Field layerInterface_AnimationDamageFloaters:AllBinaryLayer
    Field animationInterfaceArray_AnimationDamageFloaters:IndexedAnimation[]
    Field circularIndexUtil_AnimationDamageFloaters_t:CircularIndexUtil
    Field dx_AnimationDamageFloaters:Int
    Field dy_AnimationDamageFloaters:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AnimationDamageFloaters()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AnimationDamageFloaters:AnimationDamageFloaters(layerInterface:AllBinaryLayer, animationInterfaceArray:IndexedAnimation[], dx:Int, dy:Int)
        Self.jinit_DamageFloaters()
        Self.jfields_AnimationDamageFloaters()
        Self.animationInterfaceArray_AnimationDamageFloaters = animationInterfaceArray
        If 1 Then
            Local index:Int = Self.animationInterfaceArray_AnimationDamageFloaters.Length - 1
            #jl1
            While index >= 0
            Self.animationInterfaceArray_AnimationDamageFloaters[index].setFrame(Self.animationInterfaceArray_AnimationDamageFloaters[index].getSize() - 1)
                index :- 1
            Wend
        End If
        Self.layerInterface_AnimationDamageFloaters = layerInterface
        Self.circularIndexUtil_AnimationDamageFloaters_t = CircularIndexUtil_S.createInstance(Self.animationInterfaceArray_AnimationDamageFloaters.Length)
        Self.dx_AnimationDamageFloaters = dx
        Self.dy_AnimationDamageFloaters = dy
        Return Self
    End Method
    

    Method add(damage:Int)
        Local i:Int = Self.circularIndexUtil_AnimationDamageFloaters_t.getIndex()
        Self.animationInterfaceArray_AnimationDamageFloaters[i].setFrame(0)
        Self.circularIndexUtil_AnimationDamageFloaters_t.next_()
    End Method
    

    Method paint(graphics_l:Graphics)
        Try
            Local viewPosition:ViewPositionBase = Self.layerInterface_AnimationDamageFloaters.getViewPosition()
            Local x:Int = viewPosition.getX()
            Local y:Int = viewPosition.getY()
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < Self.animationInterfaceArray_AnimationDamageFloaters.Length
                Local animationInterface:IndexedAnimation = Self.animationInterfaceArray_AnimationDamageFloaters[index]
                If animationInterface.getFrame() < (animationInterface.getAnimationSize() - 1) Then
                    Local delta:Int = animationInterface.getFrame() * 20
                    animationInterface.paintXY(graphics_l, x + Self.dx_AnimationDamageFloaters, (y - delta) + Self.dy_AnimationDamageFloaters)
                    animationInterface.nextFrame()
                End If
                    index :+ 1
                Wend
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Local canvasStrings_l:CanvasStrings = CanvasStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, canvasStrings_l.PAINT, e)
        End Try
    End Method
End Type

Type AnimationDamageFloaters_S
    Global jinst:AnimationDamageFloaters_S

    Function jc:AnimationDamageFloaters_S()
        If jinst = Null Then
            jinst = New AnimationDamageFloaters_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

