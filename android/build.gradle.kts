// 1. Plugins MUST be at the very top
plugins {
    // If you have other plugins defined by Flutter here, keep them!
    
    // The Google services plugin dependency goes here
    id("com.google.gms.google-services") version "4.4.4" apply false
}

// 2. All other configurations and tasks go below the plugins block
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}