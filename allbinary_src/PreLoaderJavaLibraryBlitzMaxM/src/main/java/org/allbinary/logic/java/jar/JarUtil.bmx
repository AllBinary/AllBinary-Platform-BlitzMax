' Generated Code Do Not Modify
' package org.allbinary.logic.java.jar
' juses URL URLConnection JarInputStream JarEntry JSystem IOException Exception

Type JarUtil Extends JObject
    Field jarURL_JarUtil:URL
    

    Method jinit_JarUtil:JarUtil(jarURL:URL)
        Self.jarURL_JarUtil = jarURL
        Return Self
    End Method
    

    Method show()
        Local cache:Int[] = New Int[1024]
        Try
            Local conn:URLConnection = Self.jarURL_JarUtil.openConnection()
            Local jis:JarInputStream = New JarInputStream.jinit_JarInputStream(conn.getInputStream())
            #jl1
            While jr_true
                Local entry:JarEntry = jis.getNextJarEntry()
                If entry <> Null Then
                    If (Not entry.isDirectory()) Then
                        Local offset:Int = 0
                        Local i:Int = 0
                        #jl2
                        While (JR.setI(i, jis.read(cache, offset, cache.Length - offset))) <> -1
                            offset :+ i
                            If offset >= cache.Length Then
                                Local newcache:Int[] = New Int[cache.Length + 1024]
                                JSystem_S.arraycopy(cache, 0, newcache, 0, cache.Length)
                                cache = newcache
                            End If
                        Wend
                        Local tmp:Int[] = New Int[offset]
                        JSystem_S.arraycopy(cache, 0, tmp, 0, offset)
                        JR.out_println(entry.getName())
                    End If
                Else
                    Exit jl1
                End If
            Wend
        Catch ex:IOException
            JR.err_println(JR.str(ex))
            ex.printStackTrace()
        End Try
    End Method
End Type

Type JarUtil_S
    Global jinst:JarUtil_S

    Function jc:JarUtil_S()
        If jinst = Null Then
            jinst = New JarUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function main(args:String[])
        New JarUtil.jinit_JarUtil(New URL.jinit_URL("file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")).show()
    End Function
End Type

