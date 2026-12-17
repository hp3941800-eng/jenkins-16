pipeline
{
   agent any
   environment{
    IMAGE_NAME='gokulnath8877/pipeline-17'
    DOCKERHUB=credentials('dockerhub-creds')
    //Docker hub user and pws
   }
   stages
   {
    stage('Checkout'){
        steps{
            checkout scm
        }
    }
    stage('Build images'){
        steps{
            sh 'sh scripts/build.sh'
        }
    }
    stage('login'){
        steps{
            sh 'sh scripts/login.sh'
        }
    }
    stage('push'){
        steps{
            sh 'sh scripts/push.sh'
        }
    }
   }
   post{
    always{sh 'docker logout'}
    success{echo 'image pushed successfully'}
    failure{echo 'build failed'}
   }
}