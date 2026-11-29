' Generated Code Do Not Modify
' package org.allbinary.animation
' juses ProceduralAnimationInterfaceFactoryInterface NullUtil VectorInfo BasicColor VectorAnimationFactoryInterface Exception VectorRotationGenerator VectorExplosionGenerator IndexedAnimation Animation

Type IndependentVectorExplosionRotationAnimationFactory Extends JObject Implements ProceduralAnimationInterfaceFactoryInterface
    Field framePoints_IndependentVectorExplosionRotationAnimationFactory:Int[][][]
    Field vectorInfo_IndependentVectorExplosionRotationAnimationFactory_t:VectorInfo
    Field basicColor_IndependentVectorExplosionRotationAnimationFactory_t:BasicColor
    Field vectorAnimationFactoryInterface_IndependentVectorExplosionRotationAnimationFactory_t:VectorAnimationFactoryInterface
    Field vectorExplosionGenerator_IndependentVectorExplosionRotationAnimationFactory_t:VectorExplosionGenerator

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_IndependentVectorExplosionRotationAnimationFactory()
        Self.framePoints_IndependentVectorExplosionRotationAnimationFactory = NullUtil_S.getInstance().NULL_INT_ARRAY_ARRAY_ARRAY
        Self.vectorExplosionGenerator_IndependentVectorExplosionRotationAnimationFactory_t = VectorExplosionGenerator_S.getInstance()
    End Method
    

    Method jinit_IndependentVectorExplosionRotationAnimationFactory:IndependentVectorExplosionRotationAnimationFactory(vectorInfo_l:VectorInfo, basicColor_l:BasicColor, vectorAnimationFactoryInterface_l:VectorAnimationFactoryInterface)
        Self.jfields_IndependentVectorExplosionRotationAnimationFactory()
        Self.vectorInfo_IndependentVectorExplosionRotationAnimationFactory_t = vectorInfo_l
        Self.basicColor_IndependentVectorExplosionRotationAnimationFactory_t = basicColor_l
        Self.vectorAnimationFactoryInterface_IndependentVectorExplosionRotationAnimationFactory_t = vectorAnimationFactoryInterface_l
        Self.init()
        Return Self
    End Method
    

    Method init()
        Self.framePoints_IndependentVectorExplosionRotationAnimationFactory = VectorRotationGenerator_S.getInstance().getInstance(Self.vectorInfo_IndependentVectorExplosionRotationAnimationFactory_t)
    End Method
    

    Method getInstanceAnimation:Animation(animationInterface:Animation)
        Local frame:Int = 0
        If animationInterface <> Null Then
            Local rotationAnimationInterface:IndexedAnimation = IndexedAnimation(animationInterface)
            frame = rotationAnimationInterface.getFrame()
        End If
        Local points:Int[][][] = Self.vectorExplosionGenerator_IndependentVectorExplosionRotationAnimationFactory_t.getInstance(Self.framePoints_IndependentVectorExplosionRotationAnimationFactory[frame], 6, Self.vectorExplosionGenerator_IndependentVectorExplosionRotationAnimationFactory_t.ROTATION)
        Return Self.vectorAnimationFactoryInterface_IndependentVectorExplosionRotationAnimationFactory_t.getInstance(points, Self.basicColor_IndependentVectorExplosionRotationAnimationFactory_t)
    End Method
End Type

Type IndependentVectorExplosionRotationAnimationFactory_S
    Global jinst:IndependentVectorExplosionRotationAnimationFactory_S

    Function jc:IndependentVectorExplosionRotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New IndependentVectorExplosionRotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

