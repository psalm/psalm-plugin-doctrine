Feature: Paginator
  In order to paginate Doctrine Queries safely
  As a Psalm user
  I need Psalm to typecheck Paginator

  Background:
    Given I have Doctrine plugin enabled
    And I have the following code preamble
      """
      <?php
          use Doctrine\ORM\Tools\Pagination\Paginator;

          /** @psalm-mutable */
          interface I {
            /** @psalm-impure */
            public function aMethod(): void;
          }

          /**
           * @template T
           * @param class-string<T> $type
           * @return Paginator<T>
           * @psalm-suppress DeprecatedClass, InvalidReturnType
           * @psalm-capabilities read-props
           */
          function paginate(string $type) {}

      """
    # Psalm enables cache when there's a composer.lock file
    And I have empty composer.lock

  @Paginator
  Scenario: Paginator allows iteration
    Given I have the following code
      """
      foreach (paginate(I::class) as $v) {}
      """
    When I run Psalm
    Then I see no errors

  @Paginator
  Scenario: Paginator provides typed elements for iteration
    Given I have the following code
      """
      foreach (paginate(I::class) as $v) {
        $v->aMethod();
        atan($v);
      }
      """
    When I run Psalm
    Then I see these errors
      | Type            | Message                                          |
      | InvalidArgument | Argument 1 of atan expects float, but I provided |
    And I see no other errors
