name: build
on: [push, workflow_dispatch]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: unzip -o axiom-rotation-fix.zip -d project
      - uses: actions/setup-java@v4
        with:
          distribution: temurin
          java-version: '21'
      - uses: gradle/actions/setup-gradle@v4
        with:
          gradle-version: '9.2.0'
      - run: gradle build
        working-directory: project
      - uses: actions/upload-artifact@v4
        with:
          name: axiom-rotation-fix
          path: project/build/libs/*.jar
