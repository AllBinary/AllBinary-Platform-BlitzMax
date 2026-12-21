' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.tactical
' juses BasicAI InputProbability Visitor Canvas AllBinaryLayer GameInput MyRandomFactory GameTickTimeDelayHelperFactory JInteger AllBinaryLayerManager Exception

Type BasicRandomAI Extends BasicAI
    Field i_random_BasicRandomAI:Int
    Field inputProbability_BasicRandomAI_t:InputProbability
    Field visitor_BasicRandomAI_t:Visitor
    Field keyArray_BasicRandomAI:Int[]
    Field myRandomFactory_BasicRandomAI_t:MyRandomFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicRandomAI()
        Self.i_random_BasicRandomAI = 0
        Self.keyArray_BasicRandomAI = [Int(Canvas_S.jc().UP), Int(Canvas_S.jc().DOWN), Int(Canvas_S.jc().LEFT), Int(Canvas_S.jc().RIGHT), Int(Canvas_S.jc().KEY_NUM1), Int(Canvas_S.jc().KEY_NUM7), Int(Canvas_S.jc().KEY_NUM9)]
        Self.myRandomFactory_BasicRandomAI_t = MyRandomFactory_S.getInstance()
    End Method
    

    Method jinit_BasicRandomAI:BasicRandomAI(ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput, inputProbability_l:InputProbability, visitor_l:Visitor)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Self.jfields_BasicRandomAI()
        Self.inputProbability_BasicRandomAI_t = inputProbability_l
        Self.visitor_BasicRandomAI_t = visitor_l
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        If Self.inputProbability_BasicRandomAI_t.getTimeDelayHelper().isTime(GameTickTimeDelayHelperFactory_S.getInstance().startTime) Then
            Self.i_random_BasicRandomAI = Self.myRandomFactory_BasicRandomAI_t.getAbsoluteNextInt(Self.inputProbability_BasicRandomAI_t.getMax())
            Local repeat_:Int = False
            Local repeatLikelyhoodIntegerArray:JInteger[] = Self.inputProbability_BasicRandomAI_t.getRepeatLikelyhoodIntegerArray()
            If (Self.getLastKey() <> -1) And (JInteger(JR.agetO(repeatLikelyhoodIntegerArray, Self.getLastKey())).intValue() >= Self.i_random_BasicRandomAI) Then
                repeat_ = True
            End If
            If (Not repeat_) Then
                Local likelyhoodIntegerArray:JInteger[][] = Self.inputProbability_BasicRandomAI_t.getLikelyhoodIntegerArray()
                Self.i_random_BasicRandomAI = Self.myRandomFactory_BasicRandomAI_t.getAbsoluteNextInt(Self.inputProbability_BasicRandomAI_t.getMax())
                Local size:Int = Self.keyArray_BasicRandomAI.Length
                Local likelyhoodIntegerKeyArray:JInteger[]
                If 1 Then
                    Local index:Int = 0
                    #jl1
                    While index < size
                    Local key:Int = Self.keyArray_BasicRandomAI[index]
                    likelyhoodIntegerKeyArray = likelyhoodIntegerArray[key]
                    If (likelyhoodIntegerArray.Length >= key) And (likelyhoodIntegerKeyArray[0] <> Null) Then
                        If (Self.i_random_BasicRandomAI >= likelyhoodIntegerKeyArray[0].intValue()) And (Self.i_random_BasicRandomAI < likelyhoodIntegerKeyArray[1].intValue()) Then
                            Self.setLastKey(key)
                            Exit jl1
                        End If
                    End If
                        index :+ 1
                    Wend
                End If
            End If
            Self.visitor_BasicRandomAI_t.visit(Self)
        End If
    End Method
End Type

Type BasicRandomAI_S
    Global jinst:BasicRandomAI_S

    Function jc:BasicRandomAI_S()
        If jinst = Null Then
            jinst = New BasicRandomAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

