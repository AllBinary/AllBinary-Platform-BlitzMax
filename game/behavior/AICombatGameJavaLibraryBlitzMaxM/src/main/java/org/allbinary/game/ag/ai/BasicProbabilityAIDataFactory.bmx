' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses JInteger Canvas SmallIntegerSingletonFactory InputProbability NoTimeDelayHelper ABHashtable

Type BasicProbabilityAIDataFactory Extends JObject

    Method jinit_BasicProbabilityAIDataFactory:BasicProbabilityAIDataFactory()
        Return Self
    End Method
    

    Method getInstance:ABHashtable()
        Local likelyhoodIntegerArray:JInteger[][] = BasicProbabilityAIDataFactory_S.jnewArray2_JInteger(Canvas_S.jc().KEY_NUM9 + 1, 2)
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        likelyhoodIntegerArray[Canvas_S.jc().UP][0] = smallIntegerSingletonFactory_l.getAt(0)
        likelyhoodIntegerArray[Canvas_S.jc().UP][1] = smallIntegerSingletonFactory_l.getAt(10)
        likelyhoodIntegerArray[Canvas_S.jc().DOWN][0] = smallIntegerSingletonFactory_l.getAt(10)
        likelyhoodIntegerArray[Canvas_S.jc().DOWN][1] = smallIntegerSingletonFactory_l.getAt(14)
        likelyhoodIntegerArray[Canvas_S.jc().LEFT][0] = smallIntegerSingletonFactory_l.getAt(14)
        likelyhoodIntegerArray[Canvas_S.jc().LEFT][1] = smallIntegerSingletonFactory_l.getAt(18)
        likelyhoodIntegerArray[Canvas_S.jc().RIGHT][0] = smallIntegerSingletonFactory_l.getAt(18)
        likelyhoodIntegerArray[Canvas_S.jc().RIGHT][1] = smallIntegerSingletonFactory_l.getAt(22)
        likelyhoodIntegerArray[Canvas_S.jc().KEY_NUM7][0] = smallIntegerSingletonFactory_l.getAt(22)
        likelyhoodIntegerArray[Canvas_S.jc().KEY_NUM7][1] = smallIntegerSingletonFactory_l.getAt(26)
        likelyhoodIntegerArray[Canvas_S.jc().KEY_NUM9][0] = smallIntegerSingletonFactory_l.getAt(26)
        likelyhoodIntegerArray[Canvas_S.jc().KEY_NUM9][1] = smallIntegerSingletonFactory_l.getAt(30)
        likelyhoodIntegerArray[Canvas_S.jc().KEY_NUM1][0] = smallIntegerSingletonFactory_l.getAt(30)
        likelyhoodIntegerArray[Canvas_S.jc().KEY_NUM1][1] = smallIntegerSingletonFactory_l.getAt(40)
        Local repeatLikelyhoodIntegerArray:JInteger[] = New JInteger[Canvas_S.jc().KEY_NUM9 + 1]
        repeatLikelyhoodIntegerArray[Canvas_S.jc().UP] = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(0))
        repeatLikelyhoodIntegerArray[Canvas_S.jc().DOWN] = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(0))
        repeatLikelyhoodIntegerArray[Canvas_S.jc().LEFT] = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(0))
        repeatLikelyhoodIntegerArray[Canvas_S.jc().RIGHT] = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(0))
        repeatLikelyhoodIntegerArray[Canvas_S.jc().KEY_NUM7] = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(0))
        repeatLikelyhoodIntegerArray[Canvas_S.jc().KEY_NUM9] = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(0))
        repeatLikelyhoodIntegerArray[Canvas_S.jc().KEY_NUM1] = JR.boxInteger(smallIntegerSingletonFactory_l.getAt(10))
        Local inputProbability_l:InputProbability = New InputProbability.jinit_InputProbability(likelyhoodIntegerArray, repeatLikelyhoodIntegerArray, 42, NoTimeDelayHelper_S.jc().SINGLETON)
        Return inputProbability_l.toHashtable()
    End Method
End Type

Type BasicProbabilityAIDataFactory_S
    Global jinst:BasicProbabilityAIDataFactory_S

    Function jc:BasicProbabilityAIDataFactory_S()
        If jinst = Null Then
            jinst = New BasicProbabilityAIDataFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method

    Function jnewArray2_JInteger:JInteger[][](a:Int, b:Int)
        Local result:JInteger[][] = New JInteger[][a]
        For Local i:Int = 0 Until a
            result[i] = New JInteger[b]
        Next
        Return result
    End Function
End Type

