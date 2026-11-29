' Generated Code Do Not Modify
' package org.allbinary.graphics.pipeline
' juses MyRandomFactory BasicGraphicsPipeline BasicArrayList Exception

Type RandomTranslation Extends JObject

    Method jinit_RandomTranslation:RandomTranslation()
        Return Self
    End Method
End Type

Type RandomTranslation_S
    Global jinst:RandomTranslation_S

    Function jc:RandomTranslation_S()
        If jinst = Null Then
            jinst = New RandomTranslation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:BasicArrayList(vector:BasicArrayList, howMuch:Int)
        Local myRandomFactory_l:MyRandomFactory = MyRandomFactory_S.getInstance()
        Local x:Int = -myRandomFactory_l.getNextInt(howMuch)
        Local y:Int = myRandomFactory_l.getNextInt(howMuch)
        Local graphicsPipe:BasicGraphicsPipeline = New BasicGraphicsPipeline.jinit_BasicGraphicsPipeline(vector)
        graphicsPipe.createMatrix()
        graphicsPipe.translate(x, y)
        Return graphicsPipe.getMatrix()
    End Function
End Type

