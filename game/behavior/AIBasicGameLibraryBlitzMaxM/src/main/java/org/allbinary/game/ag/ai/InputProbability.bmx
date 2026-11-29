' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses SmallIntegerSingletonFactory JInteger TimeDelayHelper StdUtil ABHashtable

Type InputProbability Extends JObject
    Field likelyhoodIntegerArray_InputProbability:JInteger[][]
    Field repeatLikelyhoodIntegerArray_InputProbability:JInteger[]
    Field max_InputProbability:Int
    Field timeDelayHelper_InputProbability_t:TimeDelayHelper
    

    Method jinit_InputProbability:InputProbability(likelyhoodIntegerArray:JInteger[][], repeatLikelyhoodIntegerArray:JInteger[], max:Int, timeDelayHelper_l:TimeDelayHelper)
        Self.likelyhoodIntegerArray_InputProbability = likelyhoodIntegerArray
        Self.repeatLikelyhoodIntegerArray_InputProbability = repeatLikelyhoodIntegerArray
        Self.max_InputProbability = max
        Self.timeDelayHelper_InputProbability_t = timeDelayHelper_l
        Return Self
    End Method
    

    Method getLikelyhoodIntegerArray:JInteger[][]()
        Return Self.likelyhoodIntegerArray_InputProbability
    End Method
    

    Method getRepeatLikelyhoodIntegerArray:JInteger[]()
        Return Self.repeatLikelyhoodIntegerArray_InputProbability
    End Method
    

    Method getMax:Int()
        Return Self.max_InputProbability
    End Method
    

    Method getTimeDelayHelper:TimeDelayHelper()
        Return Self.timeDelayHelper_InputProbability_t
    End Method
    

    Method toHashtable:ABHashtable()
        Local hashtable:ABHashtable = StdUtil_S.getInstance().createHashtable()
        hashtable.put(InputProbability_S.jc().INPUT_PROBABILITY, Self)
        Return hashtable
    End Method
End Type

Type InputProbability_S
    Global jinst:InputProbability_S
    Field INPUT_PROBABILITY:JInteger

    Function jc:InputProbability_S()
        If jinst = Null Then
            jinst = New InputProbability_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.INPUT_PROBABILITY = SmallIntegerSingletonFactory_S.getInstance().getAt(0)
    End Method
End Type

